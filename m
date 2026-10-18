From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rio-tiler: 9.4.7 -> 9.6.1
Date: Sun, 18 Oct 2026 20:20:38 +0000
Message-ID: <575738.patch.c96983cad99f@nixpkgs.nixlore.dev>
In-Reply-To: <575738@nixpkgs.nixlore.dev>
References: <575738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575738/commits/c96983cad99f4452ddf25627e180385d5a69391e
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018202038.RLxB9IsrRycxa9NvYNAtyXL5gSteUvw3Ecwj4jyxqz8@z>

---
 .../python-modules/rio-tiler/default.nix      | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index 3b80ed78f1ed..a55562059d46 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -12,6 +12,7 @@
   h5netcdf,
   hatchling,
   httpx2,
+  isochron,
   morecantile,
   numexpr,
   numpy,
@@ -22,19 +23,20 @@
   rasterio,
   rioxarray,
   typing-extensions,
+  xarray,
   zarr,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "rio-tiler";
-  version = "9.4.7";
+  version = "9.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cogeotiff";
     repo = "rio-tiler";
     tag = finalAttrs.version;
-    hash = "sha256-Me5RMVB5ZHokrT5tNROZmXhN16f30f+Y0vPvpj5H4zM=";
+    hash = "sha256-zn2bzICIiUYIDWL55Kp9w+T7X6D8an5H4GjXE/oL9Q4=";
   };
 
   build-system = [ hatchling ];
@@ -55,11 +57,20 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     s3 = [ boto3 ];
-    xarray = [ rioxarray ];
+    xarray = [
+      xarray
+      rioxarray
+    ];
     zarr = [
+      isochron
       obstore
       zarr
     ];
+    geoarray = [
+      isochron
+      rioxarray
+      xarray
+    ];
     geotiff = [
       async-geotiff
       obstore
@@ -87,6 +98,10 @@ buildPythonPackage (finalAttrs: {
 
     # test is failing on aarch64
     "test_geoxarray_reader"
+
+    # fixed in v10, not really possible to backport
+    "test_geozarr_reader"
+    "test_geozarr_reader_async"
   ];
 
   meta = {
