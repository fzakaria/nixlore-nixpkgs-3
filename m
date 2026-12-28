From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] cudaPackages_13_5.tensorrt: 11.4.1 -> 11.5.1 on Jetson
Date: Mon, 28 Dec 2026 03:58:25 +0000
Message-ID: <608339.patch.ee840f34a57b@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/ee840f34a57b8e24b1e0522fca3b91e0b3b4cad5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035825.o1b5kj58ZwC2DrfRqdcSvbLiljSt182wQT4B3_em0n8@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../_cuda/manifests/tensorrt/README.md        |  2 ++
 .../manifests/tensorrt/redistrib_11.5.1.json  | 21 +++++++++++++++++++
 .../packages/tensorrt-samples/package.nix     |  4 ++++
 .../packages/tensorrt-samples/passthru.nix    |  3 ++-
 .../cuda-modules/packages/tensorrt.nix        |  8 ++++---
 pkgs/top-level/cuda-packages.nix              |  4 ++--
 6 files changed, 36 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
index 59ce11e714db..f47a627e7fa9 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
@@ -33,5 +33,7 @@ TensorRT 11.x has no linux-sbsa build for CUDA 12. JetPack 7.2.2 and later use t
 11.4.1, built with CUDA 13.4. NVIDIA supports it on Jetson with CUDA 13.2 Update 2 and CUDA 13.4 Update 1 or later.
 For CUDA 13.3, use the 11.1.0 Linux SBSA build.
 
+[JetPack 7.3 / CUDA 13.5: TensorRT 11.5.1](https://developer.nvidia.com/tensorrt/download/11x)
+
 The 11.x Linux SBSA tarballs are not listed in the GitHub README, but follow the same naming convention as the x86_64
 tarballs, with `aarch64` in place of `x86_64` (e.g., `Linux-aarch64-cuda-13.4`).
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.1.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.1.json
new file mode 100644
index 000000000000..652eaaaf017f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.1.json
@@ -0,0 +1,21 @@
+{
+    "release_date": "2026-12-22",
+    "release_label": "11.5.1",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.5.1.12",
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "md5": "62ffd5b8fafacb1b4c3ab1dbc4bcd9c1",
+                "relative_path": "tensorrt/11.5.1/tars/TensorRT-Enterprise-11.5.1.12-Linux-aarch64-cuda-13.5-Release-external.tar.zst",
+                "sha256": "43d761c41d504f53c4b6d4138034cc4af78bc8cde402d95010fd56b0885aa305",
+                "size": "2562502390"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index 58b065aad0c8..be24e45bee64 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -147,6 +147,10 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v11.5";
         hash = "sha256-VqdX3Ibn4AMhxDJzkkeJUolYYKU+47dDfUVnD3SUckI=";
       };
+      "11.5.1" = {
+        tag = "v11.5";
+        hash = "sha256-VqdX3Ibn4AMhxDJzkkeJUolYYKU+47dDfUVnD3SUckI=";
+      };
     }
   );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index c3f0d9cc0cd8..e3b40ee1323f 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -40,7 +40,8 @@ in
           "11.3.0" = sample-data_11_0_0;
           "11.4.0" = sample-data_11_0_0;
           "11.4.1" = sample-data_11_0_0;
-          "11.5.0" = sample-data_11_0_0; # Releases 11.1 through 11.5 are missing sample data
+          "11.5.0" = sample-data_11_0_0;
+          "11.5.1" = sample-data_11_0_0; # Releases 11.1 through 11.5 are missing sample data
         }
     );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index ae5eec51274f..9e2c711050a9 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -18,6 +18,7 @@ buildRedist (
   finalAttrs:
   let
     majorVersion = lib.versions.major finalAttrs.version;
+    release = _cuda.lib.majorMinorPatch finalAttrs.version;
 
     tensorrtAtLeast = lib.versionAtLeast finalAttrs.version;
     tensorrtOlder = lib.versionOlder finalAttrs.version;
@@ -190,6 +191,7 @@ buildRedist (
     '';
 
     # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
+    # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes-11/11.5.1.html
     # TensorRT 11.4.1 supports Jetson Orin and Thor with JetPack 7.2.2 or newer, using the Linux SBSA CUDA 13.4 build.
     # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes-11/11.4.1.html
     # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
@@ -225,10 +227,10 @@ buildRedist (
         assertion = tensorrtAtLeast105 -> allCCNewerThan75;
       }
       {
-        message = "TensorRT ${finalAttrs.version} does not support Jetson devices (found ${cudaCapabilitiesJSON})";
+        message = "TensorRT ${finalAttrs.version} does not support Jetson with CUDA ${cudaMajorMinorVersion} (found ${cudaCapabilitiesJSON})";
         assertion =
-          tensorrtAtLeast "11.2.1" && _cuda.lib.majorMinorPatch finalAttrs.version != "11.4.1"
-          -> !hasJetsonCudaCapability;
+          hasJetsonCudaCapability && tensorrtAtLeast "11.2.1"
+          -> release == "11.4.1" || (release == "11.5.1" && cudaAtLeast "13.5");
       }
     ];
 
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 65ebe36d0ad3..2cacafc0daa7 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -30,7 +30,7 @@ let
   #   - linux-aarch64 (pre-Thor Jetson) is historically least supported; we use the latest release available.
   #   - TensorRT 11.x has no linux-sbsa build for CUDA 12. Jetson devices use TensorRT 10.x with CUDA 12 and CUDA 13.0
   #     and 13.1, 11.1.0 with CUDA 13.3, and the JetPack 7.2.2+ release 11.4.1 with CUDA 13.2 Update 2
-  #     and CUDA 13.4 Update 1 or later.
+  #     and CUDA 13.4 Update 1 or later, except CUDA 13.5 (JetPack 7.3, TensorRT 11.5.1).
   # - cublas: a package set selects a standalone release only when it is a newer patch release of the cuBLAS shipped
   #   with its CUDA release (same major and minor version); evaluation fails otherwise, so drop or update the pin when
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
@@ -238,7 +238,7 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "11.4.1" else "11.5.0";
+    tensorrt = if hasJetsonCudaCapability then "11.5.1" else "11.5.0";
   };
 in
 {
