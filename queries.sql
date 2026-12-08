Q1

SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT "Order ID") AS total_orders,
       COUNT(DISTINCT "Customer ID") AS total_customers,
       ROUND(SUM(Sales),0) AS total_sales
FROM superstore;

Q2: Category

SELECT Category, ROUND(SUM(Sales),0) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;

Q3: Region

SELECT Region, ROUND(SUM(Sales),0) AS total_sales
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;

Q6: Yearly sales

SELECT Year, ROUND(SUM(Sales),0) AS total_sales
FROM superstore
GROUP BY Year
ORDER BY Year;

Q11: Growth %

WITH yearly AS (
  SELECT Year, SUM(Sales) AS s FROM superstore GROUP BY Year
)
SELECT Year,
       ROUND(s,0) AS sales,
       ROUND((s - LAG(s) OVER (ORDER BY Year)) * 100.0 / LAG(s) OVER (ORDER BY Year), 1) AS growth_pct
FROM yearly;