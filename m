From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: 3.13.3 -> 3.13.4
Date: Sat, 12 Dec 2026 00:39:05 +0000
Message-ID: <601104.patch.faca1f1608f8@nixpkgs.nixlore.dev>
In-Reply-To: <601104@nixpkgs.nixlore.dev>
References: <601104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601104/commits/faca1f1608f80da064ee3a0ec3b93fdae13a8627
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OSGeo/gdal/compare/v3.13.3...v3.13.4

Changelog: https://github.com/OSGeo/gdal/blob/v3.13.4/NEWS.md
---
 pkgs/by-name/gd/gdal/package.nix              | 17 ++---------
 pkgs/by-name/gd/gdal/proj-9.9.0-compat.patch  | 29 -------------------
 ...r_gml_billion_laugh-expat-2.10-fixup.patch |  5 ----
 3 files changed, 2 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/gd/gdal/proj-9.9.0-compat.patch
 delete mode 100644 pkgs/by-name/gd/gdal/test_ogr_gml_billion_laugh-expat-2.10-fixup.patch

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 30b9ab97bd77..b15f5ad0e9e8 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -83,28 +83,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdal" + lib.optionalString useMinimalFeatures "-minimal";
-  version = "3.13.3";
+  version = "3.13.4";
 
   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "gdal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8rTCv0Nsb+BhRypwXDY5SWP7Bo1vqJBlm7y6YCOMa2M=";
+    hash = "sha256-1UQUyYGMa7jPqYelIljo7qFHBO4GFIj1IrieDhsyF8c=";
   };
 
-  patches = [
-    # https://github.com/OSGeo/gdal/pull/15259
-    ./proj-9.9.0-compat.patch
-
-    (fetchpatch {
-      name = "test_ogr_gml_billion_laugh-expat-2.10.patch";
-      url = "https://github.com/OSGeo/gdal/commit/7cf7bb5976130bb065cfc05f5ba9aedee77b62c1.diff";
-      hash = "sha256-cRYW+OkXLWpEXnomkG1Ojm/wF1CjeCrwHVpc2u6hS7k=";
-    })
-  ]
-  # https://github.com/OSGeo/gdal/pull/15471#issuecomment-6845965799
-  ++ lib.optional stdenv.hostPlatform.isDarwin ./test_ogr_gml_billion_laugh-expat-2.10-fixup.patch;
-
   nativeBuildInputs = [
     bison
     cmake
diff --git a/pkgs/by-name/gd/gdal/proj-9.9.0-compat.patch b/pkgs/by-name/gd/gdal/proj-9.9.0-compat.patch
deleted file mode 100644
index 97a338f4b698..000000000000
--- a/pkgs/by-name/gd/gdal/proj-9.9.0-compat.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/autotest/utilities/test_gdalalg_mdim_info.py b/autotest/utilities/test_gdalalg_mdim_info.py
-index 33b87f60fc..63c283b350 100755
---- a/autotest/utilities/test_gdalalg_mdim_info.py
-+++ b/autotest/utilities/test_gdalalg_mdim_info.py
-@@ -180,7 +180,14 @@ def test_gdalalg_mdim_info_all_options():
- def test_gdalalg_mdim_info_binary(gdal_path):
- 
-     out = gdaltest.runexternal(f"{gdal_path} mdim info ../gdrivers/data/netcdf/byte.nc")
--    assert json.loads(out) == {
-+
-+    info = json.loads(out)
-+
-+    # make PROJ 9.9.0 output equivalent to previous versions (#15250)
-+    srs = info["arrays"]["Band1"]["srs"]
-+    srs["wkt"] = srs["wkt"].replace("(E)", "easting").replace("(N)", "northing")
-+
-+    expected = {
-         "arrays": {
-             "Band1": {
-                 "attributes": {
-@@ -313,6 +320,8 @@ def test_gdalalg_mdim_info_binary(gdal_path):
-         "type": "group",
-     }
- 
-+    assert info == expected
-+
- 
- def test_gdalalg_mdim_info_completion_array_invalid_ds(gdal_path):
- 
diff --git a/pkgs/by-name/gd/gdal/test_ogr_gml_billion_laugh-expat-2.10-fixup.patch b/pkgs/by-name/gd/gdal/test_ogr_gml_billion_laugh-expat-2.10-fixup.patch
deleted file mode 100644
index b0697ae30e59..000000000000
--- a/pkgs/by-name/gd/gdal/test_ogr_gml_billion_laugh-expat-2.10-fixup.patch
+++ /dev/null
@@ -1,5 +0,0 @@
---- a/autotest/ogr/ogr_gml.py
-+++ b/autotest/ogr/ogr_gml.py
-@@ -2605 +2605 @@ def test_ogr_gml_billion_laugh(parser):
--    if parser == "EXPAT":
-+    if True:
