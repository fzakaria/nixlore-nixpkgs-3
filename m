From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix CUDA build
Date: Sun, 27 Dec 2026 18:59:01 +0000
Message-ID: <608174.patch.77f00319e45a@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174/commits/77f00319e45aad4e04b0eb6c7e22452676ffd5c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..df14b00d1291 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -173,6 +173,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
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
@@ -386,6 +394,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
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
