From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix CUDA build
Date: Sun, 27 Dec 2026 18:59:01 +0000
Message-ID: <608174.patch.814e9bc21e5f@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174/commits/814e9bc21e5fa7e724151ab26b785ba9e8669943
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..54fe548d54e2 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -386,6 +386,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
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
