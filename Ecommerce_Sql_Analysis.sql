CREATE DATABASE ecommerce_sales;
USE  ecommerce_sales;
SHOW TABLES;
USE ecommerce_sales;
SHOW COLUMNS FROM cleaned_ecommerce_sales;

SELECT * 
FROM cleaned_ecommerce_sales
LIMIT 10;
SELECT COUNT(*) AS Total_Records
FROM cleaned_ecommerce_sales;
-- Average Customer Rating
SELECT AVG(customer_rating) AS Average_Rating
FROM cleaned_ecommerce_sales;
-- Revenue By Product Category
SELECT product_category,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY product_category
ORDER BY Total_Revenue DESC;
-- Payment Method Analysis
SELECT payment_method,
       COUNT(*) AS Total_Orders,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY payment_method
ORDER BY Total_Revenue DESC;
-- Region-Wise Revenue
SELECT region,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY region
ORDER BY Total_Revenue DESC;
-- Monthly Revenue Analysis
SELECT MONTH(order_date) AS Month,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY MONTH(order_date)
ORDER BY Month;
-- Average Delivery Days By Region
SELECT region,
       AVG(delivery_days) AS Average_Delivery_Days
FROM cleaned_ecommerce_sales
GROUP BY region
ORDER BY Average_Delivery_Days;
-- Average Customer Rating By Prduct Category
SELECT product_category,
       AVG(customer_rating) AS Average_Rating
FROM cleaned_ecommerce_sales
GROUP BY product_category
ORDER BY Average_Rating DESC;
-- Total Quantity Sold By Product Category
SELECT product_category,
       SUM(quantity) AS Total_Quantity
FROM cleaned_ecommerce_sales
GROUP BY product_category
ORDER BY Total_Quantity DESC;
-- Top 5 Customer By Revenue
SELECT customer_id,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY customer_id
ORDER BY Total_Revenue DESC
LIMIT 5;
-- Average Discount By Product Category
SELECT product_category,
       AVG(discount) AS Average_Discount
FROM cleaned_ecommerce_sales
GROUP BY product_category
ORDER BY Average_Discount DESC;
-- Revenue By Payment Method And Region 
SELECT region,
       payment_method,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY region, payment_method
ORDER BY region, Total_Revenue DESC;
-- Highest Revenue Order

SELECT order_id,
       customer_id,
       revenue
FROM cleaned_ecommerce_sales
ORDER BY revenue DESC
LIMIT 1;
-- Average Reveune By Region 
SELECT region,
       AVG(revenue) AS Average_Revenue
FROM cleaned_ecommerce_sales
GROUP BY region
ORDER BY Average_Revenue DESC;
-- Customer Having Revenue Greater Than 5000
SELECT customer_id,
       SUM(revenue) AS Total_Revenue
FROM cleaned_ecommerce_sales
GROUP BY customer_id
HAVING SUM(revenue) > 5000
ORDER BY Total_Revenue DESC;
-- Revenue Category (CASE WHEN)
SELECT order_id,
       revenue,
       CASE
           WHEN revenue >= 1000 THEN 'High Revenue'
           WHEN revenue >= 500 THEN 'Medium Revenue'
           ELSE 'Low Revenue'
       END AS Revenue_Category
FROM cleaned_ecommerce_sales;
--  Rank Customer By Revenue (RANK)
SELECT customer_id,
       SUM(revenue) AS Total_Revenue,
       RANK() OVER (ORDER BY SUM(revenue) DESC) AS Customer_Rank
FROM cleaned_ecommerce_sales
GROUP BY customer_id;
-- CTE- Top 5 Customer By Revenue
WITH Customer_Revenue AS (
    SELECT customer_id,
           SUM(revenue) AS Total_Revenue
    FROM cleaned_ecommerce_sales
    GROUP BY customer_id
)

SELECT *
FROM Customer_Revenue
ORDER BY Total_Revenue DESC
LIMIT 5;
-- SELF JOIN- Customer From Same Region
SELECT
    a.customer_id AS Customer_1,
    b.customer_id AS Customer_2,
    a.region
FROM cleaned_ecommerce_sales a
JOIN cleaned_ecommerce_sales b
ON a.region = b.region
AND a.customer_id <> b.customer_id
LIMIT 10;

