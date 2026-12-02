From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.pysplashsurf: init at 0.14.1.0
Date: Wed, 02 Dec 2026 21:10:18 +0000
Message-ID: <596808.patch.689d9ec6fb35@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/689d9ec6fb35782f4cec42b3a10262365d62884a
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211018.Pjugcsp6WHlRyVuX9-JfweU7HxtlQXDyL9H6yt_emzE@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/pysplashsurf/default.nix   | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysplashsurf/default.nix

diff --git a/pkgs/development/python-modules/pysplashsurf/default.nix b/pkgs/development/python-modules/pysplashsurf/default.nix
new file mode 100644
index 000000000000..2b71697a3c86
--- /dev/null
+++ b/pkgs/development/python-modules/pysplashsurf/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # crate hooks
+  rustPlatform,
+  stdenv,
+
+  # dependencies
+  numpy,
+  meshio,
+
+  # tests
+  pytestCheckHook,
+  trimesh,
+}:
+
+# The Python distribution version is the PEP 440 string "0.14.1.0", while the
+# upstream release tag and the Cargo crate version are "v0.14.1"/"0.14.1".
+let
+  splashsurfTag = "v0.14.1";
+  splashsurfSrc = fetchFromGitHub {
+    owner = "InteractiveComputerGraphics";
+    repo = "splashsurf";
+    tag = splashsurfTag;
+    hash = "sha256-jm2fTZHkQlzBUuCfdJGP/GcEM0zi4U29MpJhmzuI2J0=";
+  };
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysplashsurf";
+  version = "0.14.1.0";
+  pyproject = true;
+
+  src = splashsurfSrc;
+
+  # Use fetchCargoVendor rather than importCargoLock: the latter reads
+  # ${src}/Cargo.lock at evaluation time, which nixpkgs CI rejects with
+  # allow-import-from-derivation = false. fetchCargoVendor is a fixed-output
+  # derivation and keeps evaluation free of IFD.
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Dlu+uFt2Nu0DHnFmg/CbMAKP89oT5Xsd42TuZTQLLXo=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [ numpy ];
+
+  optional-dependencies.meshio = [ meshio ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    meshio
+    trimesh
+  ];
+
+  # test_calling.py shells out to the splashsurf CLI for its end-to-end
+  # comparisons, and no splashsurf package exists in nixpkgs. The two
+  # marching-cubes tests in that file still run; the four CLI tests do not.
+  disabledTests = [
+    "test_no_post_processing_f32"
+    "test_no_post_processing_f64"
+    "test_with_post_processing_f32"
+    "test_with_post_processing_f64"
+  ];
+
+  # The Python bindings live in the pysplashsurf subdirectory and link against
+  # the splashsurf crates of the same workspace. Build those first so maturin
+  # reuses the compiled release artifacts instead of rebuilding them.
+  preBuild = ''
+    cargo build \
+      --release \
+      --target ${stdenv.targetPlatform.rust.rustcTargetSpec} \
+      -p splashsurf_lib \
+      -p splashsurf
+  '';
+
+  buildAndTestSubdir = "pysplashsurf";
+
+  pythonImportsCheck = [ "pysplashsurf" ];
+
+  meta = {
+    description = "Python bindings for the splashsurf SPH surface reconstruction library";
+    homepage = "https://github.com/InteractiveComputerGraphics/splashsurf";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.fluffy-den ];
+    mainProgram = "pysplashsurf";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b43d4d5b4bb..f9be2bf62852 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16636,6 +16636,8 @@ self: super: with self; {
 
   pyspinel = callPackage ../development/python-modules/pyspinel { };
 
+  pysplashsurf = callPackage ../development/python-modules/pysplashsurf { };
+
   pyspnego = callPackage ../development/python-modules/pyspnego { };
 
   pysptk = callPackage ../development/python-modules/pysptk { };
