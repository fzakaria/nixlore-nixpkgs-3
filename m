From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: 1.0.1 -> 1.1.0
Date: Mon, 14 Dec 2026 16:50:03 +0000
Message-ID: <602394.patch.4ed0a98ba7c8@nixpkgs.nixlore.dev>
In-Reply-To: <602394@nixpkgs.nixlore.dev>
References: <602394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602394/commits/4ed0a98ba7c87e79f5ba1ae54d499d57ae081bab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librosa/librosa/compare/1.0.1...1.1.0

Changelog: https://github.com/librosa/librosa/releases/tag/1.1.0
---
 .../python-modules/librosa/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 28cc809d6aec..ba293c3f6028 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -22,7 +22,6 @@
   soxr,
 
   # tests
-  packaging,
   pytest-cov-stub,
   pytest-mpl,
   pytestCheckHook,
@@ -33,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "librosa";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -41,11 +40,15 @@ buildPythonPackage (finalAttrs: {
     repo = "librosa";
     tag = finalAttrs.version;
     fetchSubmodules = true; # for test data
-    hash = "sha256-A3Pc33UMegFFe30H3J35+t5yKoVRGRV74VoWVUBDmy0=";
+    hash = "sha256-qfOdVyz06+5ferQc+9gvDLUOQ4tdYKyWHGd9mOjFT6Q=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    # Only `lazy.attach_stub` is used, which is available in 0.4
+    "lazy_loader"
+  ];
   dependencies = [
     decorator
     joblib
@@ -66,7 +69,6 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "librosa" ];
 
   nativeCheckInputs = [
-    packaging
     pytest-cov-stub
     pytest-mpl
     pytestCheckHook
@@ -77,14 +79,20 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.display;
 
   disabledTests = [
-    # requires network access
+    # Require internet access
     "test_cite_badversion"
+    "test_cite_missing_bib_entry"
     "test_cite_released"
     "test_cite_unreleased"
+    "test_core_phase3_return_types"
     "test_example"
     "test_example_info"
+    "test_hybrid_tempogram_deprecations"
+    "test_interp_variable_grids"
     "test_load_resample"
     "test_loadx"
+    "test_stream_file_and_bridge_parity"
+    "test_stream_invalid_sources_and_bounds"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError (numerical comparison fails)
@@ -95,6 +103,7 @@ buildPythonPackage (finalAttrs: {
     "test_nnls_matrix"
     "test_nnls_multiblock"
     "test_onset_detect"
+    "test_onset_strength_complex_phase_reset"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Flaky (numerical comparison fails)
