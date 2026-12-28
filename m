From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] cudaPackages_13_5.cuquantum: 26.11.0 -> 26.12.0 with cuTENSOR 2.9 and cuSOLVERMp 0.10
Date: Mon, 28 Dec 2026 03:58:22 +0000
Message-ID: <608339.patch.429c4c88ea9f@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/429c4c88ea9f54b4c75728f9e1d65a03f376edfa
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035822.__Ypyq_Dev8h5sFcDy9nnKTWgguovv8EUmHhCc8l-ko@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 doc/release-notes/rl-2705.section.md          |  2 +
 .../_cuda/manifests/cuquantum/README.md       |  2 +
 .../cuquantum/redistrib_26.12.0.json          | 43 +++++++++++
 .../cuda-modules/packages/cuquantum.nix       | 76 ++++++++++++-------
 pkgs/top-level/cuda-packages.nix              | 10 +--
 5 files changed, 99 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.12.0.json

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b1c39165d101..2525de035e59 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -22,6 +22,8 @@
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
   The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
 
+- `cudaPackages_13_5.libcusolvermp`: 0.9.1 → 0.10.0 ([Breaking changes](https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html#breaking-changes)).
+
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
 
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
index 7df6d7a3e44f..4d02eda195d9 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
@@ -5,3 +5,5 @@ Link: <https://developer.download.nvidia.com/compute/cuquantum/redist/>
 Requirements: <https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies>
 
 NOTE: 26.11.0 requires cuTENSOR 2.8.0 or newer. Distributed cuTensorNet requires cuSOLVERMp 0.9.1 through 0.9.x.
+
+NOTE: 26.12.0 requires cuTENSOR 2.9.0 or newer. Distributed cuTensorNet requires cuSOLVERMp 0.10.0 through 0.10.x.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.12.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.12.0.json
new file mode 100644
index 000000000000..df9d446933dc
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.12.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-12-14",
+    "release_label": "26.12.0",
+    "release_product": "cuquantum",
+    "cuquantum": {
+        "name": "NVIDIA cuQuantum",
+        "license": "cuQuantum",
+        "license_path": "cuquantum/LICENSE.txt",
+        "version": "26.12.0.14",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.12.0.14_cuda12-archive.tar.xz",
+                "sha256": "27ff8f13433744a28ce277fc3488a3f97dfec0687d9bdfdaa5500edf7818ab2f",
+                "md5": "4da2952f89dc536ebe707416957712fa",
+                "size": "359248684"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.12.0.14_cuda13-archive.tar.xz",
+                "sha256": "8965877ee60d5338a14fd4182605887375a02b95be4e08fcbc99b24af852ad27",
+                "md5": "2dc9f9b7070d563ffc39ae1dbfcdf4fe",
+                "size": "353429104"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.12.0.14_cuda12-archive.tar.xz",
+                "sha256": "edbf2d4362e2317c12bd94e224fca22b9622bb6d517261c16ac5f9e5667631fa",
+                "md5": "ff5487deb546310e66d1517a87a0d51c",
+                "size": "358029572"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.12.0.14_cuda13-archive.tar.xz",
+                "sha256": "6e889a3994722243f7c13b09d8b27ef53075fe93bd8ecb18231e8a94ae4a9c4b",
+                "md5": "68fb07fddfcc790bcb4c448df6858dad",
+                "size": "352092440"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 436618206b92..ac7757cc3e17 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -15,6 +15,26 @@ buildRedist (
   let
     inherit (backendStdenv) cudaCapabilities;
     cuquantumAtLeast = lib.versionAtLeast finalAttrs.version;
+    # https://docs.nvidia.com/cuda/cuquantum/26.12.0/getting-started/index.html#cutensornet-distributed-decomposition-deps-label
+    # https://docs.nvidia.com/cuda/cuquantum/26.11.0/getting-started/index.html#cutensornet-distributed-decomposition-deps-label
+    series = lib.versions.majorMinor finalAttrs.version;
+    cutensorMinor = if cuquantumAtLeast "26.12" then "2.9" else "2.8";
+    cutensorTooOld = cuquantumAtLeast "26.09" && lib.versionOlder libcutensor.version cutensorMinor;
+    checkDistributed =
+      libcusolvermp.meta.available
+      && nccl.meta.available
+      && lib.elem series [
+        "26.09"
+        "26.11"
+        "26.12"
+      ];
+    wrongTensorMinor = lib.versions.majorMinor libcutensor.version != cutensorMinor;
+    solverMin = if series == "26.12" then "0.10.0" else "0.9.1";
+    solverMax = if series == "26.12" then "0.11.0" else "0.10.0";
+    wrongSolver =
+      lib.versionOlder libcusolvermp.version solverMin
+      || lib.versionAtLeast libcusolvermp.version solverMax;
+    wrongNccl = lib.versionOlder nccl.version "2.29" || lib.versionAtLeast nccl.version "3";
   in
   {
     redistName = "cuquantum";
@@ -59,15 +79,6 @@ buildRedist (
       }
     ];
 
-    brokenAssertions = [
-      {
-        message =
-          "cuQuantum releases since 26.09.0 (found ${finalAttrs.version})"
-          + " require cuTENSOR 2.8.0 or newer (found ${libcutensor.version})";
-        assertion = cuquantumAtLeast "26.09" -> lib.versionAtLeast libcutensor.version "2.8";
-      }
-    ];
-
     meta = {
       description = "Set of high-performance libraries and tools for accelerating quantum computing simulations at both the circuit and device level by orders of magnitude";
       longDescription = ''
@@ -76,28 +87,35 @@ buildRedist (
       '';
       homepage = "https://developer.nvidia.com/cuquantum-sdk";
       changelog = "https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html";
-      # https://docs.nvidia.com/cuda/cuquantum/26.11.0/getting-started/index.html#distributed-tensor-decomposition-additional-requirements
+
       problems =
-        lib.optionalAttrs
-          (
-            lib.elem (lib.versions.majorMinor finalAttrs.version) [
-              "26.09"
-              "26.11"
-            ]
-            && libcusolvermp.meta.available
-            && (
-              lib.versionOlder libcusolvermp.version "0.9.1" || lib.versionAtLeast libcusolvermp.version "0.10.0"
-            )
-          )
-          {
-            incompatible-cusolvermp = {
-              kind = "broken";
-              message = ''
-                cuTensorNet distributed QR and SVD require cuSOLVERMp >= 0.9.1 and < 0.10.0.
-                This CUDA package set supplies cuSOLVERMp ${libcusolvermp.version}.
-              '';
-            };
+        lib.optionalAttrs cutensorTooOld {
+          incompatible-cutensor = {
+            kind = "broken";
+            message = "cuQuantum ${finalAttrs.version} requires cuTENSOR ${cutensorMinor}.0 or newer (found ${libcutensor.version}).";
+          };
+        }
+        // lib.optionalAttrs (checkDistributed && !cutensorTooOld && wrongTensorMinor) {
+          incompatible-distributed-cutensor = {
+            kind = "broken";
+            message = "cuTensorNet distributed QR and SVD require cuTENSOR ${cutensorMinor}.x (found ${libcutensor.version}).";
+          };
+        }
+        // lib.optionalAttrs (checkDistributed && wrongSolver) {
+          incompatible-cusolvermp = {
+            kind = "broken";
+            message = ''
+              cuTensorNet distributed QR and SVD require cuSOLVERMp >= ${solverMin} and < ${solverMax}.
+              This CUDA package set supplies cuSOLVERMp ${libcusolvermp.version}.
+            '';
+          };
+        }
+        // lib.optionalAttrs (checkDistributed && wrongNccl) {
+          incompatible-nccl = {
+            kind = "broken";
+            message = "cuTensorNet distributed QR and SVD require NCCL >= 2.29 and < 3 (found ${nccl.version}).";
           };
+        };
     };
   }
 )
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 6ff656257448..985fbb6f33ab 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -44,8 +44,8 @@ let
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
   #     CUDA 12.
   #   - Jetson Orin is supported with CUDA 13 only from CUDA 13.2, when it moved to linux-sbsa.
-  # - cusolvermp: cuTensorNet 26.11 checks for cuSOLVERMp >= 0.9.1 and < 0.10.0 at runtime. Both versions use
-  #   libcusolverMp.so.0, so use 0.9.1 throughout each package set.
+  # - cusolvermp: cuTensorNet 26.11 checks for cuSOLVERMp >= 0.9.1 and < 0.10.0 at runtime.
+  #   cuTensorNet 26.12 checks for cuSOLVERMp >= 0.10.0 and < 0.11.0 at runtime.
   # - cusparselt:
   #   - 0.7.0 requires CUDA 12.8 or newer, so we keep 0.6.3 for CUDA 12.6.
   #   - 0.8.x supports CUDA 12.9 and newer, so we keep 0.7.1 for CUDA 12.8.
@@ -228,10 +228,10 @@ let
     cuda = "13.5.1";
     cudnn = "9.29.0";
     cudss = "1.0.0";
-    cuquantum = "26.11.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.12.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
-    cutensor = "2.8.1";
+    cutensor = "2.9.0";
     nppplus = "0.10.0";
     nvcomp = "6.1.0";
     nvidia-driver = "620.70.06";
