From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] cudaPackages_13_5.{cudnn,cudnn_jit}: 9.28.1 -> 9.29.0
Date: Mon, 28 Dec 2026 03:58:18 +0000
Message-ID: <608339.patch.ffbc98a36d08@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/ffbc98a36d080a5a15aefa84dca426582882e069
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035818.9TyxcHgCfnhVSFYKe1MBxhA4bHmfwixepdICVsGRYWM@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../_cuda/manifests/cudnn/README.md           |   2 +-
 .../manifests/cudnn/redistrib_9.29.0.json     | 113 ++++++++++++++++++
 .../cuda-modules/packages/cudnn.nix           |   2 +-
 pkgs/top-level/cuda-packages.nix              |   4 +-
 4 files changed, 117 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.29.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
index fb091d04b78f..8d428ff0adce 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
@@ -2,7 +2,7 @@
 
 Link: <https://developer.download.nvidia.com/compute/cudnn/redist/>
 
-Requirements: <https://docs.nvidia.com/deeplearning/cudnn/backend/v9.8.0/reference/support-matrix.html#gpu-cuda-toolkit-and-cuda-driver-requirements>
+Requirements: <https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/support-matrix.html#gpu-cuda-toolkit-and-cuda-driver-requirements>
 
 8.9.7 is the latest release from the 8.x series and supports everything but Jetson.
 8.9.5 is the latest release from the 8.x series that supports Jetson.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.29.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.29.0.json
new file mode 100644
index 000000000000..8edaa3b43aa1
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.29.0.json
@@ -0,0 +1,113 @@
+{
+    "release_date": "2026-12-02",
+    "release_label": "9.29.0",
+    "release_product": "cudnn",
+    "cudnn": {
+        "name": "NVIDIA CUDA Deep Neural Network library",
+        "version": "9.29.0.40",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.29.0.40_cuda12-archive.tar.xz",
+                "sha256": "d941ed10c4e61ad05e6d13d6047bb5bba5d2be0d2385acc38bf238ae870f3226",
+                "md5": "39894f7f4afbe075f0ea4496f965f8c2",
+                "size": "1013068600"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.29.0.40_cuda13-archive.tar.xz",
+                "sha256": "2d3bd3b2a0eea4ac499f6c42004d14c38bb485bb771f7df1c445baf0352cb9c6",
+                "md5": "e5e1a8a19bc95d41af7c317cd22eae45",
+                "size": "842109024"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.29.0.40_cuda12-archive.tar.xz",
+                "sha256": "2f1c76f71cc8b161e1d4cc39aa50a191cdf07d666b154d330efeeb91631aa744",
+                "md5": "86ceddfe63297a332b3e1f881e5c3ea2",
+                "size": "1017038728"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.29.0.40_cuda13-archive.tar.xz",
+                "sha256": "1898267b3cd5e8349d2c6b078348c5eba8c99c1b954c14ac2abe2304bf038518",
+                "md5": "93191f5d6fc47772833bcc9d5782a29c",
+                "size": "988190020"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.29.0.40_cuda12-archive.zip",
+                "sha256": "f7329baaed1fcbd950ac3375574c0ce6c540d71abe7895073920a0517b6c7e2d",
+                "md5": "cf248da199fbf2177380090d5e4ce5c8",
+                "size": "1887842318"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.29.0.40_cuda13-archive.zip",
+                "sha256": "45ef0ef560be027d3d3febacf6c1025a055766ff029f585bdd80481ec6078e3a",
+                "md5": "c182b9fd233b4217e6e0c6ed44b6b450",
+                "size": "1300282963"
+            }
+        },
+        "windows-arm64": {
+            "cuda13": {
+                "relative_path": "cudnn/windows-arm64/cudnn-windows-arm64-9.29.0.40_cuda13-archive.zip",
+                "sha256": "3c69985c92964f292ea09d7850a521a2c4a655148a7372e55bd1fa63058324be",
+                "md5": "987f95e722fa267ea8962f41fa81bcbf",
+                "size": "978789788"
+            }
+        }
+    },
+    "cudnn_jit": {
+        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
+        "license": "cudnn",
+        "license_path": "cudnn_jit/LICENSE.txt",
+        "version": "9.29.0.40",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.29.0.40_cuda12-archive.tar.xz",
+                "sha256": "c49a5a3896ecdaf84054e1d6f824ef42df1c19a19af91597783fd9402b9296d5",
+                "md5": "3953439108b9b17156cab11635343808",
+                "size": "49386608"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.29.0.40_cuda13-archive.tar.xz",
+                "sha256": "e2074f49e41e3d0d07e13b953a8110325d6eff8ad7878e4416c9645e8105f74f",
+                "md5": "afc05657d158af15a7084256c4a6358e",
+                "size": "57816984"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.29.0.40_cuda12-archive.tar.xz",
+                "sha256": "44a9f0794ae362ff4d009414d9149c9636a74e76256193dc8f164d5d1de3ec98",
+                "md5": "d056fe543eb5800e8d67bcb1c6e04122",
+                "size": "48449272"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.29.0.40_cuda13-archive.tar.xz",
+                "sha256": "3a3136ecabf70a5384567051fc9eec50a4e3cff6315a5f82e21189afdd1b8cba",
+                "md5": "82bb213f505f794c2d1ec938a0fa8be5",
+                "size": "55897820"
+            }
+        }
+    },
+    "cudnn_samples": {
+        "name": "NVIDIA cuDNN samples",
+        "license": "cudnn",
+        "license_path": "cudnn_samples/LICENSE.txt",
+        "version": "9.29.0.40",
+        "source": {
+            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.29.0.40-archive.tar.xz",
+            "sha256": "0cfa412517fae6feb398966fb4aa610020d45aad25be5ffcf621ef379b015ec1",
+            "md5": "23588c48304d7ebdb2a70ebb08e3ab59",
+            "size": "1662964"
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 9cb79447dd70..4d595ac6f06a 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -75,7 +75,7 @@ buildRedist (
     #   to do static linking against some odd combination of CUDA 11 and cuDNN, that's on them.
     #
     #   From 9.23.0, the forward compatibility promise covers only the dynamic build: the static build supports linking
-    #   only against the CUDA release it was built with (12.9 and 13.5 for 9.28.1).
+    #   only against the CUDA release it was built with (12.9 and 13.5 for 9.29.0).
     #
     # NOTE:
     #
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 5c2deb763b6f..c48543fe31fb 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -42,7 +42,7 @@ let
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
-  #     CUDA 12, and use the latest release everywhere else.
+  #     CUDA 12.
   #   - Jetson Orin is supported with CUDA 13 only from CUDA 13.2, when it moved to linux-sbsa.
   # - cusolvermp: cuTensorNet 26.11 checks for cuSOLVERMp >= 0.9.1 and < 0.10.0 at runtime. Both versions use
   #   libcusolverMp.so.0, so use 0.9.1 throughout each package set.
@@ -226,7 +226,7 @@ let
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.5.1";
-    cudnn = "9.28.1";
+    cudnn = "9.29.0";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
     cusolvermp = "0.9.1";
