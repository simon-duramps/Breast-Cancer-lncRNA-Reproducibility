# Step 1 : Retrieve GEO data

if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}

if (!requireNamespace("GEOquery", quietly = TRUE)) {
  BiocManager::install("GEOquery")
}

library(GEOquery)

setwd("C:/Users/duram/Desktop/Recherche_scientifique/Projet_1/Projet_1.1")

list.files()
  # Here, we should see :"GSE80266_series_matrix.txt.gz" "script_1.1.R" 

fichier_geo <- file.path(getwd(), "GSE80266_series_matrix.txt.gz")

file.exists(fichier_geo)
  # If TRUE, your setup is good.

# Step 2 : Import files

file_geo <- getGEO(filename = fichier_geo, GSEMatrix = TRUE, getGPL = FALSE)

class(file_geo)
length(file_geo)
dim(exprs(file_geo))

# Step 3 : Data inspection and cleaning





































