#!/bin/bash

# Application Installation Verification Script
echo "=== Application Installation Verification ==="
echo "Date: $(date)"
echo "Host: $(hostname)"
echo "User: $(whoami)"
echo "=========================================="

# Function to check if command exists
check_command() {
    local app_name="$1"
    local command_name="$2"
    
    if command -v "$command_name" >/dev/null 2>&1; then
        local version=$($command_name --version 2>/dev/null | head -n1)
        echo "✅ $app_name: INSTALLED - $version"
        return 0
    else
        echo "❌ $app_name: NOT FOUND"
        return 1
    fi
}

# Function to check service status
check_service() {
    local service_name="$1"
    
    if systemctl is-active --quiet "$service_name" 2>/dev/null; then
        echo "✅ $service_name service: RUNNING"
        return 0
    else
        echo "❌ $service_name service: NOT RUNNING"
        return 1
    fi
}
