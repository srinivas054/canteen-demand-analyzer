SELECT * FROM canteen_analysis.bangalore_college_canteen_dataset LIMIT 10;
-- Most popular food item --

SELECT Food_Item,SUM(Quantity_Sold) AS total_sales
FROM canteen_analysis.bangalore_college_canteen_dataset
GROUP BY Food_Item
ORDER BY total_sales DESC; 

-- Highest Wastage --
SELECT Food_Item,SUM(Quantity_Wasted) AS total_waste
FROM canteen_analysis.bangalore_college_canteen_dataset
GROUP BY Food_Item
ORDER BY total_waste;

-- demand by day--
SELECT day, SUM(quantity_sold) AS total_sales
FROM bangalore_college_canteen_dataset
GROUP BY day
ORDER BY total_sales DESC;

-- peak demand time--
SELECT time, SUM(quantity_sold) AS demand
FROM bangalore_college_canteen_dataset
GROUP BY time;

-- total foood prepared vs sold --
SELECT SUM(Quantity_Prepared) AS total_prepared, SUM(Quantity_Sold) AS total_sold
FROM bangalore_college_canteen_dataset;

-- Waste percentage --
SELECT food_Item, round(SUM(Quantity_Prepared)/SUM(Quantity_Wasted)*100,2) AS waste_per
FROM bangalore_college_canteen_dataset
GROUP BY Food_Item
ORDER BY waste_per DESC;



