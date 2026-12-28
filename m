From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] cudaPackages_13_5.cuda_compat: 620.70.06 -> 620.70.10
Date: Mon, 28 Dec 2026 03:58:23 +0000
Message-ID: <608339.patch.a0c0ec8865a8@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/a0c0ec8865a8b8d75dc57c5c2ec3fdc380e22144
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035823.vukj3stFtYdj35Ff3JyXgxepXgyZ5YzPQHsLQmuNZ8E@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/cuda-modules/README.md       | 15 ++++------
 .../_cuda/manifests/nvidia-driver/README.md   |  9 +++---
 .../nvidia-driver/redistrib_620.70.06.json    | 30 -------------------
 .../nvidia-driver/redistrib_620.70.10.json    | 30 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  2 +-
 5 files changed, 41 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.06.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.10.json

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 3ed5a5ffb3d4..5ce2fe517e58 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -59,22 +59,19 @@ GPUs only), and on Jetson. It must be enabled with
 
 #### Source
 
-Up to CUDA 13.3, `cuda_compat` is part of the CUDA manifest. Starting with CUDA
-13.4, NVIDIA only lists `cuda_compat_orin` (Jetson) there, and publishes
+Starting with CUDA 13.4, NVIDIA only lists `cuda_compat_orin` (Jetson) in the CUDA manifest, and publishes
 `cuda_compat` under the `nvidia-driver` redistributable directory instead:
 
 ```
 https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/<redistSystem>/cuda_compat-<redistSystem>-<driverVersion>_cuda<major.minor>-archive.tar.xz
 ```
 
-The driver manifests list these archives only from driver 620.70.06 (CUDA 13.5)
-on, so we maintain manifests containing only `cuda_compat` in
-[`_cuda/manifests/nvidia-driver`](./_cuda/manifests/nvidia-driver/README.md),
-made by hand for older drivers. Package sets select one with the `nvidia-driver`
-key in [cuda-packages.nix](../../top-level/cuda-packages.nix), and `cuda_compat`
-uses it when the CUDA manifest has no `cuda_compat` entry. We pick the latest
+We maintain manifests containing only `cuda_compat` in
+[`_cuda/manifests/nvidia-driver`](./_cuda/manifests/nvidia-driver/README.md).
+Package sets select one with the `nvidia-driver` key in
+[cuda-packages.nix](../../top-level/cuda-packages.nix). We pick the latest
 driver release built for each CUDA release (e.g. 615.71.10 for CUDA 13.4 and
-620.70.06 for CUDA 13.5).
+620.70.10 for CUDA 13.5).
 
 #### Functioning
 
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
index 2a28db6dba07..3bda71a34d0f 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
@@ -5,17 +5,16 @@ Link: <https://developer.download.nvidia.com/compute/nvidia-driver/redist/>
 Requirements: <https://docs.nvidia.com/deploy/cuda-compatibility/>
 
 Starting with CUDA 13.4, NVIDIA no longer lists `cuda_compat` in the CUDA redistributable manifest, and publishes it
-under the `nvidia-driver` redistributable directory instead. The driver manifests up to `redistrib_615.71.10.json` do
-not list it, so those manifests are made by hand. Starting with `redistrib_620.70.06.json`, NVIDIA's driver manifests
-list `cuda_compat`; we keep only that entry, as NVIDIA lists it. Either way, these manifests only contain `cuda_compat`.
+under the `nvidia-driver` redistributable directory instead.
+These manifests only contain `cuda_compat`.
 They are named after the driver version, and each archive is built for a single CUDA release, recorded as its
 `cuda_variant`.
 
 For a driver manifest that lists `cuda_compat`, keep only that entry:
 
 ```console
-$ curl -fsSL https://developer.download.nvidia.com/compute/nvidia-driver/redist/redistrib_620.70.06.json \
-    | jq '{release_date, release_label, release_product, cuda_compat}' > redistrib_620.70.06.json
+$ curl -fsSL https://developer.download.nvidia.com/compute/nvidia-driver/redist/redistrib_620.70.10.json \
+    | jq '{release_date, release_label, release_product, cuda_compat}' > redistrib_620.70.10.json
 ```
 
 Otherwise, construct an entry from the archive's relative path, e.g.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.06.json b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.06.json
deleted file mode 100644
index e97fd56849fd..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.06.json
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  "release_date": "2026-11-04",
-  "release_label": "620.70.06",
-  "release_product": "nvidia-driver",
-  "cuda_compat": {
-    "name": "CUDA Forward Compatability",
-    "license": "NVIDIA Driver",
-    "license_path": "cuda_compat/LICENSE.txt",
-    "version": "620.70.06",
-    "linux-x86_64": {
-      "cuda13.5": {
-        "relative_path": "cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-620.70.06_cuda13.5-archive.tar.xz",
-        "sha256": "b7333482bfa55d450c63e60fb8c40d3c26e676ac53fbc31c0b0f7321cf0bb3da",
-        "md5": "1f0d27f494b6f437f83108537136451d",
-        "size": "105285384"
-      }
-    },
-    "cuda_variant": [
-      "13.5"
-    ],
-    "linux-sbsa": {
-      "cuda13.5": {
-        "relative_path": "cuda_compat/linux-sbsa/cuda_compat-linux-sbsa-620.70.06_cuda13.5-archive.tar.xz",
-        "sha256": "8fb793e20f9a1e252bee6b7caa0bab4e66d57b05e90bc39219cab060c91aa171",
-        "md5": "17f4f34ed6f34f064e44d0f3bfe7d965",
-        "size": "94962616"
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.10.json b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.10.json
new file mode 100644
index 000000000000..182ead996ee8
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_620.70.10.json
@@ -0,0 +1,30 @@
+{
+  "release_date": "2026-11-23",
+  "release_label": "620.70.10",
+  "release_product": "nvidia-driver",
+  "cuda_compat": {
+    "name": "CUDA Forward Compatability",
+    "license": "NVIDIA Driver",
+    "license_path": "cuda_compat/LICENSE.txt",
+    "version": "620.70.10",
+    "linux-x86_64": {
+      "cuda13.5": {
+        "relative_path": "cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-620.70.10_cuda13.5-archive.tar.xz",
+        "sha256": "103b8788dced53b16701fd10b2037ac9fa4c6de3a6e672dc95ee731f55d45a07",
+        "md5": "a7e91c0e389d88b61fd1ae7ed7f5f79b",
+        "size": "105296524"
+      }
+    },
+    "cuda_variant": [
+      "13.5"
+    ],
+    "linux-sbsa": {
+      "cuda13.5": {
+        "relative_path": "cuda_compat/linux-sbsa/cuda_compat-linux-sbsa-620.70.10_cuda13.5-archive.tar.xz",
+        "sha256": "7cb88c8a2db8a7394efe612f06c60f828dd6d2e93106de1a4268a74c92187d2b",
+        "md5": "badd2ea04bf03901b371256553caa54a",
+        "size": "94936444"
+      }
+    }
+  }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 985fbb6f33ab..65ebe36d0ad3 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -234,7 +234,7 @@ let
     cutensor = "2.9.0";
     nppplus = "0.10.0";
     nvcomp = "6.1.0";
-    nvidia-driver = "620.70.06";
+    nvidia-driver = "620.70.10";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
