From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optiland: 0.6.3 -> 0.7.0
Date: Sun, 20 Dec 2026 22:56:49 +0000
Message-ID: <605253.patch.52692a4f3226@nixpkgs.nixlore.dev>
In-Reply-To: <605253@nixpkgs.nixlore.dev>
References: <605253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605253/commits/52692a4f3226300d33f860c32281a00c4f1e898e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/optiland/optiland/compare/v0.6.3...v0.7.0
---
 .../python-modules/optiland/default.nix       | 39 ++++++++++++++++++-
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/optiland/default.nix b/pkgs/development/python-modules/optiland/default.nix
index c717791bfea7..258a81ef83ab 100644
--- a/pkgs/development/python-modules/optiland/default.nix
+++ b/pkgs/development/python-modules/optiland/default.nix
@@ -22,9 +22,12 @@
   vtk,
 
   # tests
+  mesa,
   pytestCheckHook,
   pytest-xdist,
+  rich,
   writableTmpDirAsHomeHook,
+  xvfb,
 
   # optional-dependencies
   pyside6,
@@ -34,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optiland";
-  version = "0.6.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "optiland";
     repo = "optiland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iyTvY+aqczzNCa13i/PnEiVAxXlqw9TWviqBANBV/sw=";
+    hash = "sha256-FCMmnERUK2CdFc0wwZymouXZAGgZ/D6m9AoJ7+RSayQ=";
   };
 
   postPatch = ''
@@ -86,11 +89,29 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     pytest-xdist
     writableTmpDirAsHomeHook
+    rich
+  ]
+  # The 3D viewer tests render with VTK's OpenGL2 backend, which needs an X
+  # display and a GL implementation. Upstream's CI runs the suite under
+  # xvfb-run with mesa, see .github/workflows/ci.yml.
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    mesa.llvmpipeHook
+    xvfb
   ]
   # No need for optional-dependencies.gui, as the relevant tests requiring the
   # gui dependencies are disabled below.
   ++ finalAttrs.finalPackage.passthru.optional-dependencies.torch;
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
+    export DISPLAY=:$((2000 + RANDOM % 1000))
+    Xvfb "$DISPLAY" -screen 0 1280x1024x24 &
+    xvfbPid=$!
+  '';
+
+  postCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
+    kill "$xvfbPid"
+  '';
+
   disabledTestPaths = [
     # From some reason, importing pyside6 during tests causes a core dump of the
     # python interpreter, so we disable all GUI tests.
@@ -98,11 +119,25 @@ buildPythonPackage (finalAttrs: {
     # Flaky test according to the experience in:
     # https://github.com/NixOS/nixpkgs/pull/572833#issuecomment-6135335498
     "tests/test_materials.py::TestBaseMaterial::test_large_array_cache_key_avoids_python_scalar_overhead"
+    # All of the type & value errors below are reported at:
+    # https://github.com/optiland/optiland/issues/1404
+    "tests/test_fileio/test_codev_writer.py::TestPrivateGlass::test_abbe_prv_matches_optiland_n" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestPrivateGlass::test_catalog_air_is_private" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestPrivateGlass::test_hikari_is_private" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestThicknessFromGlobalZ::test_thickness_solve_exported[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestThicknessFromGlobalZ::test_axial_mirror_negative_thickness[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestThicknessFromGlobalZ::test_mirror_then_lens_follows_the_fold_back[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestGlassWavelengthRange::test_outside_the_range_is_written_private" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_fileio/test_codev_writer.py::TestSpacingDirection::test_microscope20x_exports_with_global_z_spacings[backend=numpy]" # - TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "tests/test_polarization_coordinates.py::test_each_ray_can_have_its_own_frame_rotation" # - ValueError: Expected last dimension of `angles` to match number of sequence...
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/optiland/optiland/issues/927
     "tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=numpy-wide_fov]"
     "tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=torch-wide_fov]"
+    # These render through VTK, for which we have no virtual display on Darwin.
+    "tests/visualization/test_viewer_3d_camera_and_export.py"
+    "tests/visualization/system/test_gltf_export.py"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c50a1b5114f9..b8c87315b882 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13251,7 +13251,9 @@ self: super: with self; {
 
   optax = callPackage ../development/python-modules/optax { };
 
-  optiland = callPackage ../development/python-modules/optiland { };
+  optiland = callPackage ../development/python-modules/optiland {
+    inherit (pkgs) mesa;
+  };
 
   optimistix = callPackage ../development/python-modules/optimistix { };
 
