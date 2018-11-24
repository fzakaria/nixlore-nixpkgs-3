From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 10:41:17 +0000
Message-ID: <50951.c441358581@nixpkgs.nixlore.dev>
In-Reply-To: <50951@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#issuecomment-441358581
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Should I add a withOwslib parameter for the derivation?

This should be fine

```diff
diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 4c6e05149fc..efe26b217fa 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -1,6 +1,6 @@
 { buildPythonPackage, lib, fetchPypi,
   pytest, filelock, mock, pep8,
-  cython,
+  cython, isPy37,
   six, pyshp, shapely, geos, proj, numpy,
   gdal, pillow, matplotlib, pyepsg, pykdtree, scipy, owslib, fiona
 }:
@@ -24,8 +24,8 @@ buildPythonPackage rec {
     six pyshp shapely geos proj numpy
 
     # optional
-    gdal pillow matplotlib pyepsg pykdtree scipy owslib fiona
-  ];
+    gdal pillow matplotlib pyepsg pykdtree scipy fiona
+  ] ++ lib.optionals (!isPy37) [ owslib ]; # owslib is broken with python3.7
 
   meta = with lib; {
     description = ''Process geospatial data to create maps and perform analyses.'';

```
