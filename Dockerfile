
# Use Java 11 base image
FROM maven:3.9.9-eclipse-temurin-11

# Set working directory
WORKDIR /app

# Copy source code
COPY . .

# Build Spring Boot application
RUN mvn clean package -DskipTests

# Expose application port
EXPOSE 8080

# Start Spring Boot application
# This should not be changed
CMD ["java", "-jar", "target/spring-boot-web.jar"]
