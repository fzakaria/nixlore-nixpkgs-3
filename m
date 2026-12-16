From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numba: add a CUDA kernel execution test
Date: Wed, 16 Dec 2026 17:46:43 +0000
Message-ID: <603304.patch.33d825d08b66@nixpkgs.nixlore.dev>
In-Reply-To: <603304@nixpkgs.nixlore.dev>
References: <603304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603304/commits/33d825d08b6605378bacc75ef378d54f78edcd8a
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related-to: https://github.com/NixOS/nixpkgs/issues/365262
Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 .../python-modules/numba/default.nix          | 49 ++++++++++++++++++-
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index ea3475c8cafb..ab050fade06b 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -39,6 +39,11 @@
 }:
 
 let
+  numbaWithCuda = numba.override {
+    cudaSupport = true;
+    inherit cudaPackages;
+  };
+
   # `libnvvm.so` and `libdevice.10.bc` are bundled in `cuda_nvcc` up to CUDA 12.x, and shipped as a
   # dedicated redistributable from CUDA 13.0 onwards
   nvvmRoot =
@@ -143,13 +148,53 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "numba" ];
 
   passthru.testers.cuda-detect =
-    writers.writePython3Bin "numba-cuda-detect"
-      { libraries = [ (numba.override { cudaSupport = true; }) ]; }
+    writers.writePython3Bin "numba-cuda-detect" { libraries = [ numbaWithCuda ]; }
       ''
         from numba import cuda
         cuda.detect()
       '';
+
+  passthru.testers.cuda.kernel =
+    cudaPackages.writeGpuTestPython.override { python3Packages = python.pkgs; }
+      {
+        name = "numba-cuda-kernel";
+        meta.mainProgram = "tester-numba-cuda-kernel";
+        libraries = [
+          numbaWithCuda
+          numpy
+        ];
+      }
+      ''
+        import numpy as np
+        from numba import config, cuda
+
+        if config.ENABLE_CUDASIM:
+            raise RuntimeError("This test requires a real CUDA device")
+
+
+        @cuda.jit
+        def increment(values):
+            i = cuda.grid(1)
+            values[i] += 1
+
+
+        device = cuda.get_current_device()
+        print(
+            f"{device.name}, compute capability {device.compute_capability}, "
+            f"CUDA driver API {cuda.driver.get_version()}, toolkit ${cudaPackages.cudaMajorMinorVersion}",
+            flush=True,
+        )
+        config.CUDA_LOW_OCCUPANCY_WARNINGS = 0
+        values = np.arange(32, dtype=np.int32)
+        buf = cuda.to_device(values)
+        increment[1, values.size](buf)
+        cuda.synchronize()
+        np.testing.assert_array_equal(buf.copy_to_host(), values + 1)
+      '';
+
   passthru.tests = {
+    cuda.kernel = finalAttrs.passthru.testers.cuda.kernel.gpuCheck;
+
     # CONTRIBUTOR NOTE: numba also contains CUDA tests, though these cannot be run in
     # this sandbox environment. Consider building the derivation below with
     # --no-sandbox to get a view of how many tests succeed outside the sandbox.
