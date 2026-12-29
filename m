From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.executorch: 1.6.0 -> 1.7.0
Date: Tue, 29 Dec 2026 18:49:57 +0000
Message-ID: <609061.patch.b4675434d7f6@nixpkgs.nixlore.dev>
In-Reply-To: <609061@nixpkgs.nixlore.dev>
References: <609061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609061/commits/b4675434d7f6b0b88c8ce47257cf005fa116937d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.6.0...v1.7.0

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.7.0
---
 .../python-modules/executorch/default.nix     | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 9ea70d69932c..813eb18ae92b 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -4,6 +4,7 @@
   pkgs,
   buildPythonPackage,
   fetchFromGitHub,
+  python,
   pythonAtLeast,
 
   # nativeBuildInputs
@@ -39,6 +40,7 @@
 
   # tests
   expecttest,
+  filelock,
   gguf,
   hypothesis,
   kgb,
@@ -63,13 +65,13 @@ let
   cmsis-nn-src = fetchFromGitHub {
     owner = "ARM-software";
     repo = "CMSIS-NN";
-    tag = "v8.0.0";
-    hash = "sha256-sbKHsY5o6EQp9PizYkvEZTFY+jdAvSmyJH5iZB+QzVM=";
+    tag = "v8.1.0";
+    hash = "sha256-2nVWXj/cN8I57GAQoIEbdCSI3n0KRUmZGCLq0BFqF6M=";
   };
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "executorch";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -82,7 +84,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     name = "executorch";
 
     fetchSubmodules = true;
-    hash = "sha256-ypN2/wHsL6wNcw7ra/bq10sraR1CVkXGljUk3XIcs8M=";
+    hash = "sha256-foq3t2s5nT1z6D3vb7GJt37xVLMyxcEBTVVg8jA1XnQ=";
   };
 
   postPatch =
@@ -114,9 +116,15 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
         --replace-fail \
           'static char hexdigits[16] = "0123456789ABCDEF";' \
           'static char hexdigits[17] = "0123456789ABCDEF";'
-
-      sed -i "1i #include <cstdint>" backends/apple/coreml/runtime/inmemoryfs/memory_buffer.hpp
-      sed -i "1i #include <cstdint>" extension/llm/tokenizers/third-party/sentencepiece/src/sentencepiece_processor.h
+    ''
+    # The Nix cc wrapper injects torch.dev/include after CMake's -I paths.
+    # Use the other installed header copy for full-Torch targets.
+    # https://github.com/pytorch/executorch/pull/26198
+    + ''
+      substituteInPlace tools/cmake/Utils.cmake \
+        --replace-fail \
+          'target_include_directories(''${target} BEFORE PRIVATE ''${TORCH_INCLUDE_DIRS})' \
+          'target_include_directories(''${target} BEFORE PRIVATE ${torch}/${python.sitePackages}/torch/include ''${TORCH_INCLUDE_DIRS})'
     '';
 
   env = {
@@ -210,6 +218,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   nativeCheckInputs = [
     expecttest
+    filelock
     gguf
     hypothesis
     kgb
@@ -283,10 +292,11 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     "test_vit_export_to_executorch"
 
     # subprocess.CalledProcessError: Command '['git', 'rev-parse', 'HEAD:third-party/ao']'
-    "test_cu134_keeps_explicit_torchao_source_build"
+    "test_explicit_torchao_source_build_is_kept"
 
-    # Generated fake cmake script: /bin/bash: bad interpreter: No such file or directory
+    # Generated fake scripts: /bin/bash: bad interpreter: No such file or directory
     "test_build_enables_smoke_and_propagates_failures"
+    "test_only_reporting_editable_jobs_set_the_test_config"
 
     # ModuleNotFoundError: No module named 'torchtune'
     "test_download_and_convert_cli_exposes_converter_callback"
