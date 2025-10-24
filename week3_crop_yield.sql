CREATE DATABASE CropYieldDB;
USE CropYieldDB;
 
select * from crop_yield;

select count(*) from crop_yield;

SELECT * FROM crop_yield
WHERE Crop IS NULL
   OR Crop_Year IS NULL
   OR Season IS NULL
   OR State IS NULL 
   OR Area IS NULL
   OR Production IS NULL
   OR Annual_Rainfall IS NULL
   OR Fertilizer IS NULL
   OR Pesticide IS NULL
   OR Yield IS NULL;
   
   
   
SELECT Crop, Crop_Year, Season, State,Area,Production,Annual_Rainfall,Fertilizer,Pesticide,Yield, COUNT(*) AS dup_count
FROM crop_yield
GROUP BY Crop, Crop_Year, Season, State,Area,Production,Annual_Rainfall,Fertilizer,Pesticide,Yield
HAVING COUNT(*) > 1;

-- Total crops per state:
SELECT State, COUNT(DISTINCT Crop) AS Total_Crops
FROM crop_yield
GROUP BY State;

-- Average Yield per Crop or per State:

SELECT Crop, AVG(Yield) AS Avg_Yield
FROM crop_yield
GROUP BY Crop;

-- Top 5 crops by Production:

SELECT Crop, SUM(Production) AS Total_Production
FROM crop_yield
GROUP BY Crop
ORDER BY Total_Production DESC
LIMIT 5;

-- Trend Analysis
SELECT Crop_Year, SUM(Production) AS Yearly_Production
FROM crop_yield
GROUP BY Crop_Year
ORDER BY Crop_Year;


-- Yield vs Fertilizer or Pesticide usage (correlation check):
SELECT Crop, AVG(Fertilizer) AS Avg_Fertilizer, AVG(Yield) AS Avg_Yield
FROM crop_yield
GROUP BY Crop;

CREATE USER 'cropuser'@'localhost' IDENTIFIED BY 'mypassword';
GRANT ALL PRIVILEGES ON CropYieldDB.* TO 'cropuser'@'localhost';
FLUSH PRIVILEGES;


