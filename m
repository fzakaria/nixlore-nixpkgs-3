From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] cudaPackages_13_5.nvcomp: 6.0.0 -> 6.1.0
Date: Mon, 28 Dec 2026 03:58:17 +0000
Message-ID: <608339.patch.84e63ea7f27a@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/84e63ea7f27ab00b91b9f3b74134b4f6d84e1ff6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035817.IE3gue2HmAO_fTGWsZPdTpqwEiYprVPNTllOIgP5LXk@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../manifests/nvcomp/redistrib_6.1.0.json     | 57 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  2 +-
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.1.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.1.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.1.0.json
new file mode 100644
index 000000000000..cbee91aabd80
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.1.0.json
@@ -0,0 +1,57 @@
+{
+    "release_date": "2026-12-01",
+    "release_label": "6.1.0",
+    "release_product": "nvcomp",
+    "nvcomp": {
+        "name": "NVIDIA nvCOMP library",
+        "version": "6.1.0.15",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-6.1.0.15_cuda12-archive.tar.xz",
+                "sha256": "bef703f5754162eee72e69ca88eecd75b5484688b75f9dc4f1120d8f785778ce",
+                "md5": "3d9c647e149c3bdf4e372afaf3fab8a4",
+                "size": "75770656"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-6.1.0.15_cuda13-archive.tar.xz",
+                "sha256": "6ae05e27ccab303fdb29009605a6ddf5abfc64be7fd95ae43c5e615bf69d3376",
+                "md5": "3e0075f2ac0102eaee948ebac2f0bbba",
+                "size": "62121692"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-6.1.0.15_cuda12-archive.tar.xz",
+                "sha256": "04bfc64c6a3b6d4175d4b12f9465a4bf86e3ed0566e4f7b40c8a523de5c7e606",
+                "md5": "80c60f5397101612941b96b79d1cc0de",
+                "size": "77633324"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-6.1.0.15_cuda13-archive.tar.xz",
+                "sha256": "ffb28bb76a1524f86de44bb2ed16b45841677d925326cd9199e3a017dacdd324",
+                "md5": "6a03083c47d27b3d61e4f4b8650e33d1",
+                "size": "69548448"
+            }
+        },
+        "license": "nvCOMP library",
+        "license_path": "nvcomp/LICENSE.txt",
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-6.1.0.15_cuda12-archive.zip",
+                "sha256": "db894c6ee249737dc739ebfa72defbc1a3dbf12b61cc21d4894f1680fc460893",
+                "md5": "dbd293e7229c04881bf0fcafac2f3ca0",
+                "size": "91959102"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-6.1.0.15_cuda13-archive.zip",
+                "sha256": "09861697d90ced9b09b313a34499b78c7fff7a01d0d82d2924538fcc91cff3a7",
+                "md5": "08479f0d59c06d849f33ba1d7f714d34",
+                "size": "62595209"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 23b484a23a99..5c2deb763b6f 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -233,7 +233,7 @@ let
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "6.0.0";
+    nvcomp = "6.1.0";
     nvidia-driver = "620.70.06";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
