From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optiland: 0.7.0 -> 0.7.1
Date: Wed, 23 Dec 2026 13:13:23 +0000
Message-ID: <606405.patch.b07bf1780832@nixpkgs.nixlore.dev>
In-Reply-To: <606405@nixpkgs.nixlore.dev>
References: <606405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606405/commits/b07bf17808324a611b904f0fbbf513f58e3c3587
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/optiland/optiland/compare/v0.7.0...v0.7.1
---
 .../python-modules/optiland/default.nix       | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/optiland/default.nix b/pkgs/development/python-modules/optiland/default.nix
index 258a81ef83ab..058376bcec1d 100644
--- a/pkgs/development/python-modules/optiland/default.nix
+++ b/pkgs/development/python-modules/optiland/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   stdenv,
 
   # build-system
@@ -37,15 +38,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optiland";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "optiland";
     repo = "optiland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FCMmnERUK2CdFc0wwZymouXZAGgZ/D6m9AoJ7+RSayQ=";
+    hash = "sha256-kbdmYgo+qpsEtEUjmTFBIavjJ7ZCwcDFj6e9zRJ3HbU=";
   };
+  patches = [
+    # From https://github.com/optiland/optiland/pull/1526, fixing a test
+    # failure described at https://github.com/optiland/optiland/issues/1523
+    (fetchpatch {
+      url = "https://github.com/optiland/optiland/commit/690a46f59656a1677de6f08194d84f2879a6a8f0.patch";
+      hash = "sha256-9jdjV3e2qbcZWlR+R1OWd948ojni0eGJE+qQG7HeN+Q=";
+    })
+  ];
 
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -119,17 +128,6 @@ buildPythonPackage (finalAttrs: {
     # Flaky test according to the experience in:
     # https://github.com/NixOS/nixpkgs/pull/572833#issuecomment-6135335498
     "tests/test_materials.py::TestBaseMaterial::test_large_array_cache_key_avoids_python_scalar_overhead"
-    # All of the type & value errors below are reported at:
-    # https://github.com/optiland/optiland/issues/1404
-    "tests/test_fileio/test_codev_writer.py::TestPrivateGlass::test_abbe_prv_matches_optiland_n" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestPrivateGlass::test_catalog_air_is_private" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestPrivateGlass::test_hikari_is_private" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestThicknessFromGlobalZ::test_thickness_solve_exported[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestThicknessFromGlobalZ::test_axial_mirror_negative_thickness[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestThicknessFromGlobalZ::test_mirror_then_lens_follows_the_fold_back[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestGlassWavelengthRange::test_outside_the_range_is_written_private" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_fileio/test_codev_writer.py::TestSpacingDirection::test_microscope20x_exports_with_global_z_spacings[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "tests/test_polarization_coordinates.py::test_each_ray_can_have_its_own_frame_rotation" # - ValueError: Expected last dimension of `angles` to match number of sequence...
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/optiland/optiland/issues/927
