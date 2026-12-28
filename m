From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/33] cudaPackages_13_5.libcublasmp: 0.11.0 -> 0.12.0
Date: Mon, 28 Dec 2026 03:58:19 +0000
Message-ID: <608339.patch.f7acf24467e2@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/f7acf24467e213c9b0e52ffc07f5e1eb97d9b2d0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035819.ioip9V6q03C75hbWfuJZ_GOQFYRSW_dFQuRxtxC2mFM@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../manifests/cublasmp/redistrib_0.12.0.json  | 41 +++++++++++++++++++
 .../cuda-modules/packages/libcublasmp.nix     | 37 ++++++++++++-----
 pkgs/top-level/cuda-packages.nix              |  2 +-
 3 files changed, 68 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.12.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.12.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.12.0.json
new file mode 100644
index 000000000000..87aae3d16805
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.12.0.json
@@ -0,0 +1,41 @@
+{
+    "release_date": "2026-12-02",
+    "release_label": "0.12.0",
+    "release_product": "cublasmp",
+    "libcublasmp": {
+        "name": "NVIDIA cuBLASMP library",
+        "version": "0.12.0.5952",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.12.0.5952_cuda12-archive.tar.xz",
+                "sha256": "f2aa2875a795c50c9c742b086ee0c8ec3db42edfd9959398c0d3980a294d62b8",
+                "md5": "c4901cf3db1e34e04132691259a6151d",
+                "size": "19408260"
+            },
+            "cuda13": {
+                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.12.0.5952_cuda13-archive.tar.xz",
+                "sha256": "6b856d6a648d5aeddda91ac27b652134b2564e7a8ebeaa3664b4106eb71eccdf",
+                "md5": "4bbdaab7bb1f400c6e51b603b68410b4",
+                "size": "12601000"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.12.0.5952_cuda12-archive.tar.xz",
+                "sha256": "7a7760a3343a6bfb12ae8ef3ff3bd0bdc977e258fbfae8c005bb23dfdfd74790",
+                "md5": "ef5c768cf0fde561936425862d2e8863",
+                "size": "19314308"
+            },
+            "cuda13": {
+                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.12.0.5952_cuda13-archive.tar.xz",
+                "sha256": "7a15e1cc8594418de1c4091d1635b34f5bd2c928774f8fdbc522e8b6e05fad2f",
+                "md5": "4091b734d2fd84d073049aef58d91446",
+                "size": "12463972"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index fb171c29d039..bae93e0524ba 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -2,6 +2,7 @@
   backendStdenv,
   buildRedist,
   cudaAtLeast,
+  cudaMajorMinorPatchVersion,
   cudaMajorVersion,
   lib,
   libcublas,
@@ -12,6 +13,12 @@ buildRedist (
   let
     inherit (backendStdenv) cudaCapabilities;
     cublasmpAtLeast = lib.versionAtLeast finalAttrs.version;
+    incompatibleCuda =
+      cudaMajorVersion == "13"
+      && (
+        lib.versionOlder cudaMajorMinorPatchVersion "13.0.2" || lib.versionOlder libcublas.version "13.1"
+      );
+    incompatibleNccl = lib.versionOlder nccl.version "2.29.2" || lib.versions.major nccl.version != "2";
   in
   {
     redistName = "cublasmp";
@@ -53,17 +60,6 @@ buildRedist (
         }
       ];
 
-    # NOTE: The requirement was raised to NCCL 2.29.2 when cuBLASMp 0.8.0 replaced NVSHMEM with NCCL symmetric memory:
-    # https://web.archive.org/web/20260215220513/https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
-    brokenAssertions = [
-      {
-        message =
-          "cuBLASMp releases since 0.8.0 (found ${finalAttrs.version})"
-          + " require NCCL 2.29.2 or newer (found ${nccl.version})";
-        assertion = cublasmpAtLeast "0.8" -> lib.versionAtLeast nccl.version "2.29.2";
-      }
-    ];
-
     meta = {
       description = "High-performance, multi-process, GPU-accelerated library for distributed basic dense linear algebra";
       longDescription = ''
@@ -75,6 +71,25 @@ buildRedist (
       homepage = "https://docs.nvidia.com/cuda/cublasmp";
       changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
       license = lib.licenses.nvidiaMath_sdk_sla;
+
+      # NOTE: The requirement was raised to NCCL 2.29.2 when cuBLASMp 0.8.0 replaced NVSHMEM with NCCL symmetric memory:
+      # https://web.archive.org/web/20260215220513/https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
+      problems =
+        lib.optionalAttrs (cublasmpAtLeast "0.12" && incompatibleCuda) {
+          incompatible-cuda = {
+            kind = "broken";
+            message = ''
+              cuBLASMp ${finalAttrs.version} for CUDA 13 requires CUDA 13.0 Update 2 or newer with cuBLAS 13.1 or newer.
+              Found CUDA ${cudaMajorMinorPatchVersion} with cuBLAS ${libcublas.version}.
+            '';
+          };
+        }
+        // lib.optionalAttrs (cublasmpAtLeast "0.8" && incompatibleNccl) {
+          incompatible-nccl = {
+            kind = "broken";
+            message = "cuBLASMp ${finalAttrs.version} requires NCCL >= 2.29.2 with libnccl.so.2 (found ${nccl.version}).";
+          };
+        };
     };
   }
 )
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index c48543fe31fb..6ff656257448 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -224,7 +224,7 @@ let
 
   cudaPackages_13_5 = mkCudaPackages {
     cublasdx = "26.10.0";
-    cublasmp = "0.11.0";
+    cublasmp = "0.12.0";
     cuda = "13.5.1";
     cudnn = "9.29.0";
     cudss = "1.0.0";
