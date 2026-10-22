# Reading and writing csvs and dealing with the factor data type
# importing a new dataset
carSpeeds <- read.csv(file = "data/car-speeds.csv")
head(carSpeeds) # It has 2 data types, strings and numeric

# Checking the first row, remember that we index with []
# The first argument is the rows and the second is the columns
# If we leave the columns empty R will automatically take all cols
carSpeeds[1, ]

# Looking at the effect of the header argument
carSpeeds <- read.csv(file = "data/car-speeds.csv", header = FALSE)
#?read.csv
# Checking the first row 
carSpeeds[1, ]

# Let's reload the data with a header and trying out the stringsAsFactors
# argument as TRUE
# The Color and State columns are strings (text) so we can turn them into factors
# Note: factors are for categorical data and can be ordered or unordered
# An example of an unordered factor would be Countries, there is no order
# to a list of: Germany, Kenya, Thailand, Peru
# Whereas a list of age groups does have an order: 0-16, 17-29, 30-50, 51+
# Factors have values and labels, the lists above are labels, their values 
# would be 1,2,3,4
carSpeeds <- read.csv(file = "data/car-speeds.csv", 
                      stringsAsFactors = TRUE)
carSpeeds
# We can use the ifelse function to conditionally change the value
# This asks to set the Color column (remember we can use $ to access a column 
# by name) to "Green" where values are "Blue", otherwise use the regular value
carSpeeds$Color <- ifelse(carSpeeds$Color == "Blue", 
                          "Green", 
                          carSpeeds$Color)
?ifelse # checking how this function works
carSpeeds # We now have green, but also the values of the data instead of labels

# Let's load the data again
carSpeeds <- read.csv(file = "data/car-speeds.csv", 
                      stringsAsFactors = TRUE)
str(carSpeeds) # printingthe dataframe as a string to get info on the levels of 
# the factor columns

# Loading our dataset once more as normal
carSpeeds <- read.csv(file = "data/car-speeds.csv", 
                      stringsAsFactors = FALSE)
# Applying our ifelse blue to green filter
carSpeeds$Color <- ifelse(carSpeeds$Color == "Blue", 
                          "Green", carSpeeds$Color) 

carSpeeds$Color #Checking the column to see how it changed
carSpeeds$State
# We can always look at the different values a column has with the unique function
# It is best to use this only when a column is expected to hold relatively few 
# values
unique(carSpeeds$Color) # Hmm, there are two forms of Red, "Red" and " Red"

# We can deal with the white space seen above with the strip.white argument in
# read.csv, it will remove any white space before or after text in our columns
carSpeeds <- read.csv(file="data/car-speeds.csv", 
                      stringsAsFactors = FALSE, 
                      strip.white = TRUE, 
                      sep = ",")
unique(carSpeeds$Color) # checking it worked

# TO note, you can mention the number of rows you want to see in either the head
# or tail function as the second argument
tail(carSpeeds, 30)
# We will now save the default head of the dataframe as a csv
# Despite the function being called write.csv, we still need to include the file
# type in the file argument
write.csv(head(carSpeeds), file = "data/car-speeds-cleaned.csv")

# If we want to ignore the rownames (index value) we can set row.names to FALSE
write.csv(carSpeeds, file = "data/car-speeds-cleaned.csv", 
          row.names = FALSE)

# If we want to label our NA as a value so it can be counted in analyses and 
# included in plots we can do that when saving (writing) our data
carSpeeds$Speed[4] <- NA
head(carSpeeds)
# The na argument takes a value that we want to replace NA with
write.csv(head(carSpeeds), file = "data/car-speeds-cleaned.csv", 
          row.names = FALSE, na = "-9999")


