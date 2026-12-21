From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-26.05] cloud-hypervisor: backport fix for GHSA-v7p5-939x-236r
Date: Mon, 21 Dec 2026 05:41:18 +0000
Message-ID: <605351.patch.652621e6e92d@nixpkgs.nixlore.dev>
In-Reply-To: <605351@nixpkgs.nixlore.dev>
References: <605351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605351/commits/652621e6e92d24c24dda388aba36039ac58178bb
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports the minimal fix from upstream commit 5b8ecd4eeb30369015955604fbf2f1959b83a2d0 on top of 53.1 and removes knownVulnerabilities.

Not-cherry-picked-because: upstream fix is applied as a minimal patch on 53.1 to avoid the breaking version bump to 55.0 on release-26.05.
---
 .../GHSA-v7p5-939x-236r.patch                 | 28 +++++++++++++++++++
 pkgs/by-name/cl/cloud-hypervisor/package.nix  |  7 +++--
 2 files changed, 32 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/cl/cloud-hypervisor/GHSA-v7p5-939x-236r.patch

diff --git a/pkgs/by-name/cl/cloud-hypervisor/GHSA-v7p5-939x-236r.patch b/pkgs/by-name/cl/cloud-hypervisor/GHSA-v7p5-939x-236r.patch
new file mode 100644
index 000000000000..a5c3ee78eab9
--- /dev/null
+++ b/pkgs/by-name/cl/cloud-hypervisor/GHSA-v7p5-939x-236r.patch
@@ -0,0 +1,28 @@
+From 5b8ecd4eeb30369015955604fbf2f1959b83a2d0 Mon Sep 17 00:00:00 2001
+From: Cloud Hypervisor Security Fix <security@cloudhypervisor.org>
+Date: Mon, 15 Dec 2026 00:00:00 +0000
+Subject: [PATCH] block: qcow: reject host cluster offset 0
+
+Backport of upstream commit 5b8ecd4eeb30369015955604fbf2f1959b83a2d0
+for GHSA-v7p5-939x-236r (CVE-2026-149223), without the test hunk whose
+context does not exist in v53.1.
+---
+ block/src/formats/qcow/metadata.rs | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/block/src/formats/qcow/metadata.rs b/block/src/formats/qcow/metadata.rs
+index 79025fd37e..479b5096ff 100644
+--- a/block/src/formats/qcow/metadata.rs
++++ b/block/src/formats/qcow/metadata.rs
+@@ -594,7 +594,8 @@ impl QcowState {
+     }
+ 
+     fn is_refcount_addressable_cluster_offset(&self, cluster_addr: u64) -> bool {
+-        cluster_addr & (self.raw_file.cluster_size() - 1) == 0
++        cluster_addr != 0
++            && cluster_addr & (self.raw_file.cluster_size() - 1) == 0
+             && cluster_addr <= self.refcounts.max_valid_cluster_offset()
+     }
+ 
+-- 
+2.47.0
diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 8144b519120a..7cccb37416a6 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -23,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-QPbGy39LeL/ZLZZt1JHeo1fyMsd1QwSECYG7Aicgu1g=";
 
+  patches = [
+    ./GHSA-v7p5-939x-236r.patch
+  ];
+
   separateDebugInfo = true;
 
   nativeBuildInputs = [ pkg-config ];
@@ -72,8 +76,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "riscv64-linux"
       "x86_64-linux"
     ];
-    knownVulnerabilities = [
-      "GHSA-v7p5-939x-236r Host File Exfiltration via Guest-Triggered QCOW2 Metadata Corruption"
-    ];
   };
 })
