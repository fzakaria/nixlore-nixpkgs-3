From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: 1.27.1 -> 1.32.0
Date: Wed, 29 Jul 2026 21:11:09 +0000
Message-ID: <547208.patch.d1fb4c6d6d8d@nixpkgs.nixlore.dev>
In-Reply-To: <547208@nixpkgs.nixlore.dev>
References: <547208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547208/commits/d1fb4c6d6d8d0572b537158450607d5e0711e301
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/onnxruntime/compare/v1.27.1...v1.32.0

Changelog: https://github.com/microsoft/onnxruntime/releases/tag/v1.32.0

Assisted-by: Claude Code (claude-opus-5-5)"
---
 .../dynamic-sparse-attention-cstdint.patch    |  13 ++
 pkgs/by-name/on/onnxruntime/package.nix       | 156 +++++++++++++-----
 .../python-modules/onnxruntime/default.nix    |  12 ++
 3 files changed, 140 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/on/onnxruntime/dynamic-sparse-attention-cstdint.patch

diff --git a/pkgs/by-name/on/onnxruntime/dynamic-sparse-attention-cstdint.patch b/pkgs/by-name/on/onnxruntime/dynamic-sparse-attention-cstdint.patch
new file mode 100644
index 000000000000..509289076cb3
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/dynamic-sparse-attention-cstdint.patch
@@ -0,0 +1,13 @@
+diff --git a/onnxruntime/contrib_ops/cuda/bert/dynamic_sparse_attention_impl.h b/onnxruntime/contrib_ops/cuda/bert/dynamic_sparse_attention_impl.h
+index d60bc7b9c6..e3a1d4c109 100644
+--- a/onnxruntime/contrib_ops/cuda/bert/dynamic_sparse_attention_impl.h
++++ b/onnxruntime/contrib_ops/cuda/bert/dynamic_sparse_attention_impl.h
+@@ -3,6 +3,8 @@
+ 
+ #pragma once
+ 
++#include <cstdint>
++
+ #include <cuda_runtime.h>
+ 
+ #include "contrib_ops/cpu/bert/dynamic_sparse_attention_parameters.h"
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 28c3e21cc775..e5bf08f22be1 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -3,11 +3,11 @@
   config,
   stdenv,
   fetchFromGitHub,
+  applyPatches,
   abseil-cpp,
   buildPackages,
   cmake,
-  cpuinfo,
-  eigen,
+  eigen_5,
   flatbuffers_23,
   glibcLocales,
   gtest,
@@ -52,6 +52,14 @@ let
     hash = "sha256-cLPvjkf2Au+B19PJNrUkTW/VPxybi1MpPxnIl4oo4/o=";
   };
 
+  cpuinfo-src = fetchFromGitHub {
+    name = "cpuinfo-src";
+    owner = "pytorch";
+    repo = "cpuinfo";
+    rev = "66ee79c038d70dad9f08705b2c9b3e58f6d8f512";
+    hash = "sha256-A+kTj3GthwmO2kKeG3gG/zjvvt45OmuEvAtRLzwfEyM=";
+  };
+
   safeint-src = fetchFromGitHub {
     name = "safeint-src";
     owner = "dcleblanc";
@@ -64,32 +72,40 @@ let
     name = "onnx-src";
     owner = "onnx";
     repo = "onnx";
-    tag = "v1.21.0";
-    hash = "sha256-eF6BdTwTuHh6ckuLGN1d6z2GLU47lPqtzu4zIv8+cTs=";
+    tag = "v1.23.2";
+    hash = "sha256-5o8WhE8nQbDWN2gDs+HF1wrXbMqYg5/h0FrF5y1cils=";
   };
 
   cutlass-src = fetchFromGitHub {
     name = "cutlass-src";
     owner = "NVIDIA";
     repo = "cutlass";
-    tag = "v4.4.2";
-    hash = "sha256-0q9Ad0Z6E/rO2PdM4uQc8H0E0qs9uKc3reHepiHhjEc=";
+    tag = "v4.7.0";
+    hash = "sha256-y8xejQ57FQH2NuyRdzrOQy11p3r40v8hrGoRTp265zU=";
+  };
+
+  deep_gemm-src = fetchFromGitHub {
+    name = "deep_gemm-src";
+    owner = "deepseek-ai";
+    repo = "DeepGEMM";
+    rev = "559d79fb6994a58b8a15b4b93bf13ccc16edf247";
+    hash = "sha256-g7mFyGrNqjS8I52Yu4c6Jf9SAUAToI9D7VbmfGMulEo=";
   };
 
   dlpack-src = fetchFromGitHub {
     name = "dlpack-src";
     owner = "dmlc";
     repo = "dlpack";
-    rev = "5c210da409e7f1e51ddf445134a4376fdbd70d7d";
-    hash = "sha256-YqgzCyNywixebpHGx16tUuczmFS5pjCz5WjR89mv9eI=";
+    rev = "84d107bf416c6bab9ae68ad285876600d230490d";
+    hash = "sha256-kIHBgTYaHEmweRBFtRl1pXhOyQ5TEwU8dLUssTMEnpc=";
   };
 
   coremltools-src = fetchFromGitHub {
     name = "coremltools-src";
     owner = "apple";
     repo = "coremltools";
-    tag = "7.1";
-    hash = "sha256-kajQFHpl+4UK6fp+rM8TP0GiqIFYXPVFc2x1p19rBSw=";
+    tag = "9.0";
+    hash = "sha256-A2hwsJtLM2lSTVVZW+qI5ppMNMF9SKlWZs/1wC9YAxs=";
   };
 
   fp16-src = fetchFromGitHub {
@@ -112,14 +128,17 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "onnxruntime";
-  version = "1.27.1";
+  version = "1.32.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "onnxruntime";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-i2u/JnfbJ/srsZY3ATb2YsBBXEhTGhatsr3+9eHVV3M=";
+    hash = "sha256-eZpyDFBVyJapuXTkz0AwHzv3fNj6a7MpYviPIdPINxw=";
   };
 
   patches = [
@@ -134,21 +153,31 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport [
     # Drop the orphaned ShardedMoE CUDA contrib op, whose ft_moe backend was removed upstream
-    # Fix submitted upstream: https://github.com/microsoft/onnxruntime/pull/31139
+    # Drop once upstream ports the op instead: https://github.com/microsoft/onnxruntime/pull/31191
     ./drop-orphaned-sharded-moe.patch
+
+    # Add missing <cstdint> include (`uint32_t` is undefined with nvcc)
+    ./dynamic-sparse-attention-cstdint.patch
   ];
 
   postPatch = ''
     substituteInPlace cmake/libonnxruntime.pc.cmake.in \
-      --replace-fail '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
+      --replace-fail \
+        '$'{prefix}/@CMAKE_INSTALL_ \
+        @CMAKE_INSTALL_
+
     echo "find_package(cudnn_frontend REQUIRED)" > cmake/external/cudnn_frontend.cmake
-    substituteInPlace onnxruntime/core/platform/posix/env.cc --replace-fail \
-      "return PathString{};" \
-      "return PathString(\"$out/lib/\");"
+
+    substituteInPlace onnxruntime/core/platform/posix/env.cc \
+      --replace-fail \
+        "return PathString{};" \
+        "return PathString(\"$out/lib/\");"
   ''
   + lib.optionalString effectiveStdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/onnxruntime.cmake \
-      --replace-fail "INSTALL_NAME_DIR @rpath" "INSTALL_NAME_DIR $out/lib"
+      --replace-fail \
+        "INSTALL_NAME_DIR @rpath" \
+        "INSTALL_NAME_DIR $out/lib"
   ''
   + lib.optionalString rocmSupport ''
     patchShebangs tools/ci_build/hipify-perl
@@ -185,7 +214,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    eigen
+    # Since 1.32.0, upstream pins Eigen 5.0.1 and backports a fix for int64 comparisons on SSE2
+    # (wrong Clip/Sign results): https://gitlab.com/libeigen/eigen/-/merge_requests/2831
+    (eigen_5.overrideAttrs (old: {
+      patches = old.patches or [ ] ++ [
+        "${finalAttrs.src}/cmake/patches/eigen/sse2-pcmp-lt-int64-sign.patch"
+      ];
+    }))
     glibcLocales
     howard-hinnant-date
     libpng
@@ -194,9 +229,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     protobuf
     zlib
   ]
-  ++ lib.optionals (lib.meta.availableOn effectiveStdenv.hostPlatform cpuinfo) [
-    cpuinfo
-  ]
   ++ lib.optionals pythonSupport (
     with python3Packages;
     [
@@ -280,13 +312,39 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ABSL_ENABLE_INSTALL" true)
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeBool "FETCHCONTENT_QUIET" false)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL_CPP" "${abseil-cpp.src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DLPACK" "${dlpack-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FLATBUFFERS" "${flatbuffers_23.src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MP11" "${mp11-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ONNX" "${onnx-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RE2" "${re2.src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SAFEINT" "${safeint-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL_CPP" abseil-cpp.src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DLPACK" dlpack-src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FLATBUFFERS" flatbuffers_23.src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MP11" mp11-src.outPath)
+    # Since 1.31.0, upstream patches onnx (e.g. LayerNormalization axis validation)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ONNX"
+      (applyPatches {
+        name = "onnx-src-patched";
+        src = onnx-src;
+        patches = [ "${finalAttrs.src}/cmake/patches/onnx/onnx.patch" ];
+        patchFlags = [
+          "-p1"
+          "--ignore-whitespace"
+        ];
+      }).outPath
+    )
+    # Since 1.31.0, upstream no longer looks for a system cpuinfo and relies on its own patches
+    # (e.g. thread-safe deinitialization, https://github.com/pytorch/cpuinfo/pull/400)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PYTORCH_CPUINFO"
+      (applyPatches {
+        name = "cpuinfo-src-patched";
+        src = cpuinfo-src;
+        patches =
+          lib.optionals effectiveStdenv.hostPlatform.isLinux [
+            "${finalAttrs.src}/cmake/patches/cpuinfo/fix_missing_sysfs_fallback.patch"
+          ]
+          ++ [
+            "${finalAttrs.src}/cmake/patches/cpuinfo/enable_deinit_refcounting.patch"
+          ];
+      }).outPath
+    )
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RE2" re2.src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SAFEINT" safeint-src.outPath)
     (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
     # fails to find protoc on darwin, so specify it
     (lib.cmakeFeature "ONNX_CUSTOM_PROTOC_EXECUTABLE" (lib.getExe buildPackages.protobuf))
@@ -297,7 +355,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_USE_NCCL" ncclSupport)
     (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
     (lib.cmakeBool "onnxruntime_USE_COREML" coremlSupport)
-    (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
+    # With GCC 16, LTO miscompiles (wrong devirtualization in IPA-CP clones), segfaulting unit tests
+    (lib.cmakeBool "onnxruntime_ENABLE_LTO" false)
     (lib.cmakeBool "onnxruntime_USE_TELEMETRY" false)
     # GCC 16 implemented P0952R2, which changes the output of libstdc++'s
     # std::generate_canonical. Some of onnxruntime('s tests) rely on this old
@@ -327,8 +386,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_ENABLE_PYTHON" true)
   ]
   ++ lib.optionals cudaSupport [
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${cutlass-src}")
-    (lib.cmakeFeature "onnxruntime_CUDNN_HOME" "${cudaPackages.cudnn}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" cutlass-src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DEEP_GEMM" deep_gemm-src.outPath)
+    (lib.cmakeFeature "onnxruntime_CUDNN_HOME" cudaPackages.cudnn.outPath)
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
     (lib.cmakeFeature "onnxruntime_NVCC_THREADS" "1")
   ]
@@ -341,15 +401,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" (
       builtins.concatStringsSep ";" rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets
     ))
-    (lib.cmakeFeature "onnxruntime_ROCM_HOME" "${rocmPackages.clr}")
+    (lib.cmakeFeature "onnxruntime_ROCM_HOME" rocmPackages.clr.outPath)
     # Incompatible with packaged version, far too slow to build vendored version
     (lib.cmakeBool "onnxruntime_USE_COMPOSABLE_KERNEL" false)
     (lib.cmakeBool "onnxruntime_USE_COMPOSABLE_KERNEL_CK_TILE" false)
   ]
   ++ lib.optionals coremlSupport [
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_COREMLTOOLS" "${coremltools-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FP16" "${fp16-src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PSIMD" "${psimd-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_COREMLTOOLS" coremltools-src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FP16" fp16-src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PSIMD" psimd-src.outPath)
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") # needed for psimd
   ];
 
@@ -409,12 +469,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       ../include/onnxruntime/core/providers/coreml/coreml_provider_factory.h
   '';
 
-  strictDeps = true;
-
-  # nvlink records its library directories in the device code; cuda_nvcc's nvlink wrapper removes them.
-  disallowedRequisites = lib.optionals cudaSupport [ (lib.getBin cuda_nvcc) ];
+  # See comments in `cudaPackages.nccl`
+  postFixup = lib.optionalString cudaSupport (
+    ''
+      remove-references-to -t "${lib.getBin cuda_nvcc}" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so
+    ''
+    # cuDNN and cuFFT are dlopen'ed since 1.31.0
+    + ''
+      patchelf --add-rpath "${
+        lib.makeLibraryPath [
+          cudaPackages.cudnn
+          cudaPackages.libcufft
+        ]
+      }" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so
+    ''
+  );
 
-  __structuredAttrs = true;
+  disallowedRequisites = lib.optionals cudaSupport [
+    # nvlink records its library directories in the device code; cuda_nvcc's nvlink wrapper removes them.
+    (lib.getBin cuda_nvcc)
+  ];
 
   passthru = {
     inherit cudaSupport cudaPackages ncclSupport; # for the python module
diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 7d41fc3acb08..11e27dd954b8 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -80,6 +80,18 @@ buildPythonPackage {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ]
   );
 
+  # dlopen'ed by libonnxruntime_providers_cuda.so since 1.31.0
+  # (`runtimeDependencies` only applies to executables)
+  appendRunpaths = lib.optionals onnxruntime.passthru.cudaSupport (
+    map (pkg: "${lib.getLib pkg}/lib") (
+      with onnxruntime.passthru.cudaPackages;
+      [
+        cudnn
+        libcufft
+      ]
+    )
+  );
+
   dependencies = [
     coloredlogs
     numpy
