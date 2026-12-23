From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optiland: 0.7.0 -> 0.7.1
Date: Wed, 23 Dec 2026 13:13:23 +0000
Message-ID: <606405.patch.b0371fc04a77@nixpkgs.nixlore.dev>
In-Reply-To: <606405@nixpkgs.nixlore.dev>
References: <606405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606405/commits/b0371fc04a77d23f3f52bd24983aec817d09750d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223131323.mvb6Nn9Pn7yivc4CXz0CZ6Aek9RnWuIT1TSqtKGOSpQ@z>

Diff: https://github.com/optiland/optiland/compare/v0.7.0...v0.7.1
---
 .../python-modules/optiland/default.nix         | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/optiland/default.nix b/pkgs/development/python-modules/optiland/default.nix
index 258a81ef83ab..4870721fe0cf 100644
--- a/pkgs/development/python-modules/optiland/default.nix
+++ b/pkgs/development/python-modules/optiland/default.nix
@@ -37,14 +37,14 @@
 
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
 
   postPatch = ''
@@ -119,17 +119,8 @@ buildPythonPackage (finalAttrs: {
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
+    # https://github.com/NixOS/nixpkgs/pull/606405
+    "tests/test_abbe_lens_interaction_model.py::TestAbbeLensOptimization::test_optimize_to_perpendicular_rays[backend=torch]"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/optiland/optiland/issues/927
