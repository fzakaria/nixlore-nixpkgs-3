From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/52] onnxruntime: fix CUDA build
Date: Sun, 04 Oct 2026 18:44:00 +0000
Message-ID: <570239.patch.27ff4f6cd5a8@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/27ff4f6cd5a810fb949e5bf725a70019bd5d7171
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..fd3174a0aca1 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -16,6 +16,7 @@
   nlohmann_json,
   pkg-config,
   python3Packages,
+  removeReferencesTo,
   re2,
   zlib,
   protobuf,
@@ -173,6 +174,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
         "return PathString{};" \
         "return PathString(\"$out/lib/\");"
   ''
+  # Fix FP4 compilation for sm_107 (Rubin):
+  # https://github.com/microsoft/onnxruntime/pull/34919
+  + lib.optionalString cudaSupport ''
+    substituteInPlace cmake/external/cuda_configuration.cmake \
+      --replace-fail \
+        'set(ARCHITECTURES_WITH_ACCEL "90" "100" "103" "110" "120" "121")' \
+        'set(ARCHITECTURES_WITH_ACCEL "90" "100" "103" "107" "110" "120" "121")'
+  ''
   + lib.optionalString effectiveStdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/onnxruntime.cmake \
       --replace-fail \
@@ -208,6 +217,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
+    removeReferencesTo
   ]
   ++ lib.optionals isCudaJetson [
     cudaPackages.autoAddCudaCompatRunpath
@@ -248,6 +258,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cudnn # cudnn.h
       cudnn-frontend
       cuda_cudart
+      nvtx # nvtx3/nvToolsExt.h
     ]
     ++ lib.optionals ncclSupport [ nccl ]
     ++ lib.optionals tensorrtSupport [ tensorrt ]
@@ -386,6 +397,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_ENABLE_PYTHON" true)
   ]
   ++ lib.optionals cudaSupport [
+    # Skip check_language's nested CMake probe, which does not inherit Nix's CUDA flags.
+    # ONNX Runtime's enable_language call still checks the explicit toolchain.
+    (lib.cmakeFeature "CMAKE_CUDA_COMPILER" (lib.getExe cuda_nvcc))
+
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" cutlass-src.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DEEP_GEMM" deep_gemm-src.outPath)
     (lib.cmakeFeature "onnxruntime_CUDNN_HOME" cudaPackages.cudnn.outPath)
