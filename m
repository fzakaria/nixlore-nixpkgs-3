From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django.gis: cannot use GDAL in python project
Date: Sat, 20 Jun 2020 00:06:23 +0000
Message-ID: <64451.c646903022@nixpkgs.nixlore.dev>
In-Reply-To: <64451@nixpkgs.nixlore.dev>
References: <64451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64451#issuecomment-646903022
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've eventually found a workaround by adding 
```
GDAL_LIBRARY_PATH = "/run/current-system/sw/lib/libgdal.so"
GEOS_LIBRARY_PATH = "/run/current-system/sw/lib/libgeos_c.so"
```
to settings.py and creating an entire container,but it feels like a workaround and even with the above override still does not work without the above workaround
