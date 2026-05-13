#!/usr/bin/env bash

for file in *.vcf; do
	qrencode -o "${file%.vcf}.png" -r "$file"
done

magick montage -label '%f' vcard*.png all.png
