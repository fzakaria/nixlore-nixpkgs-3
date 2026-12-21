From: "Yurij Mikhalevich" <yurij@mikhalevi.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: 4.1.3 -> 5.1.3
Date: Mon, 21 Dec 2026 19:33:53 +0000
Message-ID: <605665.patch.c5a832eecd7b@nixpkgs.nixlore.dev>
In-Reply-To: <605665@nixpkgs.nixlore.dev>
References: <605665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605665/commits/c5a832eecd7bbadecb67a95dbfd1a39239e81653
X-GitHub-Login: yurijmikhalevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/rc/rclip/package.nix | 86 +++++++++++--------------------
 1 file changed, 29 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index b40d3cc216a6..a4fd0e340b6f 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -1,83 +1,55 @@
 {
   lib,
-  stdenv,
-  python3Packages,
+  rustPlatform,
   fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libraw,
+  onnxruntime,
+  sqlite,
   versionCheckHook,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rclip";
-  version = "4.1.3";
-  pyproject = true;
+  version = "5.1.3";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yurijmikhalevich";
     repo = "rclip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zbAtpIHfmSRJXZ6A2NHa9Pka3h35ZW/Azlds4CHheuQ=";
+    fetchSubmodules = true;
+    hash = "sha256-pxdgPLwo217esBhAFtshSqEiGMcBe8+oFx/GYVo1g1M=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.11.12,<0.12.0" "uv-build"
-  '';
+  cargoHash = "sha256-tAgGMpu1y0oTLMsVUJ6SEQoK27+gFd4pOnr33uPiQzs=";
 
-  build-system = with python3Packages; [
-    uv-build
+  nativeBuildInputs = [
+    cmake
+    pkg-config
   ];
 
-  pythonRelaxDeps = [
-    "huggingface-hub"
-    "numpy"
-    "pillow"
-    "rawpy"
-    "regex"
-    "textual-image"
-  ];
-  pythonRemoveDeps = lib.optionals stdenv.hostPlatform.isDarwin [
-    # unpackaged
-    "coremltools"
-  ];
-  dependencies = with python3Packages; [
-    ftfy
-    huggingface-hub
-    numpy
+  buildInputs = [
+    libraw
     onnxruntime
-    pillow
-    pillow-heif
-    regex
-    requests
-    textual
-    textual-image
-    tqdm
-    rawpy
+    sqlite
   ];
 
-  pythonImportsCheck = [ "rclip" ];
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "system-libs" ];
 
-  nativeCheckInputs = [
-    versionCheckHook
-    python3Packages.jinja2
-  ]
-  ++ (with python3Packages; [ pytestCheckHook ]);
+  dontUseCmakeConfigure = true;
 
-  disabledTests = [
-    # requires rawpy to be built with DEMOSAIC_PACK_GPL2
-    "test_collects_native_versions_from_runtime_apis"
-    # requires rclip to be built with uv before inspecting the artifacts
-    "test_sdist_includes_compliance_inputs"
-    "test_wheel_includes_clip_legal_files"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # NativeHeifDecodeError: macOS could not render the HEIF image (in the sandbox)
-    "test_decode_path_downscales_large_heic_to_min_side"
-    "test_decode_path_returns_the_full_frame_by_default"
-    "test_thumbnail_decode_matches_the_full_frame_decode"
+  # the integration tests download the model on their first run
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
   ];
 
-  disabledTestPaths = [
-    # requires network
-    "tests/e2e/test_rclip.py"
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "AI-Powered Command-Line Photo Search Tool";
