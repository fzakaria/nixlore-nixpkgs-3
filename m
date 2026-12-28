From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/33] cudaPackages.libcusolvermp: check CUDA and NCCL requirements for 0.10.0
Date: Mon, 28 Dec 2026 03:58:21 +0000
Message-ID: <608339.patch.4522a86f3321@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/4522a86f3321d61bc69cc7553ae51c460e46d603
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035821.0N7cgrx8ImycKy_I7Z6yHqQWSyzpudmbr0a7eJ3PwkM@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/libcusolvermp.nix   | 66 ++++++++++++-------
 1 file changed, 42 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libcusolvermp.nix b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
index f8c5ead6da90..dabb9674c272 100644
--- a/pkgs/development/cuda-modules/packages/libcusolvermp.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
@@ -17,6 +17,14 @@ buildRedist (
     inherit (backendStdenv) cudaCapabilities;
     cusolvermpAtLeast = lib.versionAtLeast finalAttrs.version;
     cusolvermpOlder = lib.versionOlder finalAttrs.version;
+    undersizedWorkspace =
+      cusolvermpOlder "0.9" && lib.versionAtLeast cudaMajorMinorPatchVersion "13.2.1";
+    incompatibleCuda =
+      cudaMajorVersion == "13"
+      && (
+        lib.versionOlder cudaMajorMinorPatchVersion "13.0.2" || lib.versionOlder libcublas.version "13.1"
+      );
+    incompatibleNccl = lib.versionOlder nccl.version "2.29.2" || lib.versions.major nccl.version != "2";
   in
   {
     redistName = "cusolvermp";
@@ -61,30 +69,6 @@ buildRedist (
         }
       ];
 
-    # https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html
-    # NOTE: The getting started page requires NCCL 2.29.2 or newer; we apply the requirement from 0.9.0, since that is
-    # when cuSOLVERMp started depending on cuBLASMp 0.9.1 or newer, which requires it (see libcublasmp.nix).
-    brokenAssertions = [
-      {
-        message =
-          "cuSOLVERMp releases since 0.9.0 (found ${finalAttrs.version})"
-          + " require cuBLASMp 0.9.1 or newer (found ${libcublasmp.version})";
-        assertion = cusolvermpAtLeast "0.9" -> lib.versionAtLeast libcublasmp.version "0.9.1";
-      }
-      {
-        message =
-          "cuSOLVERMp releases since 0.9.0 (found ${finalAttrs.version})"
-          + " require NCCL 2.29.2 or newer (found ${nccl.version})";
-        assertion = cusolvermpAtLeast "0.9" -> lib.versionAtLeast nccl.version "2.29.2";
-      }
-      {
-        message =
-          "cuSOLVERMp releases before 0.9.0 (found ${finalAttrs.version}) under-report device workspace sizes"
-          + " when used with cuSOLVER from CUDA 13.2 Update 1 and newer (found ${cudaMajorMinorPatchVersion})";
-        assertion = cusolvermpOlder "0.9" -> lib.versionOlder cudaMajorMinorPatchVersion "13.2.1";
-      }
-    ];
-
     meta = {
       description = "High-performance, distributed-memory, GPU-accelerated library that provides tools for solving dense linear systems and eigenvalue problems";
       longDescription = ''
@@ -93,6 +77,40 @@ buildRedist (
       '';
       homepage = "https://developer.nvidia.com/cusolver";
       changelog = "https://docs.nvidia.com/cuda/cusolvermp/release_notes";
+
+      # https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html
+      # NOTE: The getting started page requires NCCL 2.29.2 or newer; we apply the requirement from 0.9.0, since that is
+      # when cuSOLVERMp started depending on cuBLASMp 0.9.1 or newer, which requires it (see libcublasmp.nix).
+      problems =
+        lib.optionalAttrs (cusolvermpAtLeast "0.10" && incompatibleCuda) {
+          incompatible-cuda = {
+            kind = "broken";
+            message = ''
+              cuSOLVERMp ${finalAttrs.version} for CUDA 13 requires CUDA 13.0 Update 2 or newer with cuBLAS 13.1 or newer.
+              Found CUDA ${cudaMajorMinorPatchVersion} with cuBLAS ${libcublas.version}.
+            '';
+          };
+        }
+        // lib.optionalAttrs (cusolvermpAtLeast "0.9" && incompatibleNccl) {
+          incompatible-nccl = {
+            kind = "broken";
+            message = "cuSOLVERMp ${finalAttrs.version} requires NCCL >= 2.29.2 with libnccl.so.2 (found ${nccl.version}).";
+          };
+        }
+        // lib.optionalAttrs (cusolvermpAtLeast "0.9" && lib.versionOlder libcublasmp.version "0.9.1") {
+          incompatible-cublasmp = {
+            kind = "broken";
+            message = "cuSOLVERMp ${finalAttrs.version} requires cuBLASMp 0.9.1 or newer (found ${libcublasmp.version}).";
+          };
+        }
+        // lib.optionalAttrs undersizedWorkspace {
+          undersized-workspace = {
+            kind = "broken";
+            message =
+              "cuSOLVERMp ${finalAttrs.version} under-reports device workspace sizes with cuSOLVER"
+              + " from CUDA 13.2 Update 1 or newer (found ${cudaMajorMinorPatchVersion}).";
+          };
+        };
     };
   }
 )
