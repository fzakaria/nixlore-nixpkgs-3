From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] cudaPackages.libcutensor: add 2.9.0 and check the NCCL ABI
Date: Mon, 28 Dec 2026 03:58:20 +0000
Message-ID: <608339.patch.1e0059e00ff0@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/1e0059e00ff0187ce848bef74e9d3568a427e7ae
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035820.4n80NEyOmt5UGbVS4qtOrYC_8hpdFHGhxhWre0Z5U4A@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../manifests/cutensor/redistrib_2.9.0.json   | 57 +++++++++++++++++++
 .../cuda-modules/packages/libcutensor.nix     | 23 +++++++-
 2 files changed, 78 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.9.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.9.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.9.0.json
new file mode 100644
index 000000000000..0b031dea1906
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.9.0.json
@@ -0,0 +1,57 @@
+{
+    "release_date": "2026-12-07",
+    "release_label": "2.9.0",
+    "release_product": "cutensor",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "license_path": "libcutensor/LICENSE.txt",
+        "version": "2.9.0.5",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.9.0.5_cuda12-archive.tar.xz",
+                "sha256": "f2beabafdbc4e7a62d5aeaad959224d26c410d4c43ddc85c08dbaeac3e4437b7",
+                "md5": "453db2d2bc08f973d03d58843a10909f",
+                "size": "537624848"
+            },
+            "cuda13": {
+                "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.9.0.5_cuda13-archive.tar.xz",
+                "sha256": "599abc0813f6df370142afab548bb221700b5556af43a5acaca54a7a6e9fcde3",
+                "md5": "ab570fa11e86f3f094992c7623da928f",
+                "size": "480253548"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.9.0.5_cuda12-archive.tar.xz",
+                "sha256": "ae2d91ac86092a4f12414de5acbf662d850a1cfed6a478ed00ac4a32b682bf3c",
+                "md5": "81bf1b470760486ddf7d56537a5404e2",
+                "size": "537597532"
+            },
+            "cuda13": {
+                "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.9.0.5_cuda13-archive.tar.xz",
+                "sha256": "91c8931e6cc4caf0990f5f7a91fd50277bafa5288463074376c05eaa78622e48",
+                "md5": "f32190b3d16943da3529a2489f2dcb8e",
+                "size": "478585984"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.9.0.5_cuda12-archive.zip",
+                "sha256": "e5a5c2d72b81b1fcb8dbf6ea88e67fad5234b7233c99bd7028df444a1ee47f0d",
+                "md5": "0f87bc662f62509f4eda8f8095811aec",
+                "size": "293905374"
+            },
+            "cuda13": {
+                "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.9.0.5_cuda13-archive.zip",
+                "sha256": "583e235bda685445556ef567d6fead2ea8ce39d0629f3cdb0db3ccd40a39d49d",
+                "md5": "764fd8bdd14e545a1765f1e536296cb0",
+                "size": "196913237"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/packages/libcutensor.nix b/pkgs/development/cuda-modules/packages/libcutensor.nix
index 5c4fe80a9204..fd2acee2f022 100644
--- a/pkgs/development/cuda-modules/packages/libcutensor.nix
+++ b/pkgs/development/cuda-modules/packages/libcutensor.nix
@@ -1,8 +1,8 @@
 {
-  _cuda,
   backendStdenv,
   buildRedist,
   cuda_cudart,
+  cuda_nvrtc,
   lib,
   libcublas,
   nccl,
@@ -31,7 +31,11 @@ buildRedist (finalAttrs: {
     [ (lib.getLib cuda_cudart) ] ++ lib.optionals nccl.meta.available [ (lib.getLib nccl) ]
   );
 
-  # NCCL is not available on all platforms (e.g., Jetson Orin); libcutensorMp is unusable without it.
+  appendRunpaths = lib.optionals (lib.versionAtLeast finalAttrs.version "2.9") [
+    "${lib.getLib cuda_nvrtc}/lib"
+  ];
+
+  # NCCL is not available on all platforms; libcutensorMp is unusable without it.
   autoPatchelfIgnoreMissingDeps = lib.optionals (!nccl.meta.available) [ "libnccl.so.2" ];
 
   # https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html
@@ -63,5 +67,20 @@ buildRedist (finalAttrs: {
     changelog = "https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html";
 
     license = lib.licenses.nvidiaCutensor;
+
+    # https://docs.nvidia.com/cuda/cutensor/latest/index.html#prerequisites
+    problems =
+      lib.optionalAttrs
+        (
+          lib.versionAtLeast finalAttrs.version "2.4"
+          && nccl.meta.available
+          && lib.versions.major nccl.version != "2"
+        )
+        {
+          incompatible-nccl = {
+            kind = "broken";
+            message = "cuTENSORMp requires libnccl.so.2 (found NCCL ${nccl.version}).";
+          };
+        };
   };
 })
