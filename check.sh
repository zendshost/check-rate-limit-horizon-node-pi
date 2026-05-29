#!/bin/bash

read -p "Masukkan URL: " URL

COUNT=0

echo ""
echo "Target: $URL"
echo "Menunggu sampai menemukan HTTP 429 (Jeda 5 detik setiap 100 request)..."
echo ""

while true
do
    COUNT=$((COUNT+1))

    STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

    echo "[$COUNT] Status: $STATUS"

    if [ "$STATUS" = "429" ]; then
        echo ""
        echo "======================================"
        echo " RATE LIMIT FOUND!"
        echo "======================================"
        echo "Request ke : $COUNT"
        echo ""

        curl -i "$URL"

        break
    fi

    # Jeda 2 detik setiap kelipatan 100 request
    if [ $((COUNT % 100)) -eq 0 ]; then
        echo "--> Sudah mencapai $COUNT request. Istirahat 2 detik..."
        sleep 2
    fi
done
