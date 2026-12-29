From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.executorch: 1.6.0 -> 1.7.0
Date: Tue, 29 Dec 2026 18:49:57 +0000
Message-ID: <609061.patch.f25de3c9705f@nixpkgs.nixlore.dev>
In-Reply-To: <609061@nixpkgs.nixlore.dev>
References: <609061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609061/commits/f25de3c9705f4ab24968ff43b953ac1ecc959530
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.6.0...v1.7.0

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.7.0
---
 .../python-modules/executorch/default.nix     | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 9ea70d69932c..a1ed5c0e010d 100644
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
@@ -114,9 +116,28 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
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
+    ''
+    # Fix interpreter paths in test tools generated at runtime.
+    + ''
+      substituteInPlace \
+        .ci/scripts/tests/test_install_pinned_pytorch.py \
+        .ci/scripts/tests/test_setup_webgpu_linux_deps.py \
+        --replace-fail '#!/usr/bin/env python3' '#!${python.interpreter}'
+      substituteInPlace \
+        .ci/scripts/tests/test_muse_glimmer_batching_workload.py \
+        .ci/scripts/tests/test_torchci_workflow.py \
+        --replace-fail \
+          '#!/bin/bash' \
+          '#!${stdenv.shell}'
     '';
 
   env = {
@@ -210,6 +231,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   nativeCheckInputs = [
     expecttest
+    filelock
     gguf
     hypothesis
     kgb
@@ -283,13 +305,11 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     "test_vit_export_to_executorch"
 
     # subprocess.CalledProcessError: Command '['git', 'rev-parse', 'HEAD:third-party/ao']'
-    "test_cu134_keeps_explicit_torchao_source_build"
-
-    # Generated fake cmake script: /bin/bash: bad interpreter: No such file or directory
-    "test_build_enables_smoke_and_propagates_failures"
+    "test_explicit_torchao_source_build_is_kept"
 
     # ModuleNotFoundError: No module named 'torchtune'
     "test_download_and_convert_cli_exposes_converter_callback"
+    "test_registered_model_families_have_eager_routes"
 
     # AssertionError: assert [{'repo_id': ...oken': False}] == [{'repo_id': ...oken': False}]
     # huggingface-hub now retries on HTTP 429 by itself
