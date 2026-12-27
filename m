From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] makeInitrdNGTool: use inTreeCargoUpdater
Date: Sun, 27 Dec 2026 09:17:05 +0000
Message-ID: <607971.patch.5b5aede32014@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/5b5aede32014366243a84726df0e6ebe557057b1
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/make-initrd-ng-tool.nix  | 6 +++++-
 pkgs/build-support/kernel/make-initrd-ng/update.sh | 4 ----
 2 files changed, 5 insertions(+), 5 deletions(-)
 delete mode 100755 pkgs/build-support/kernel/make-initrd-ng/update.sh

diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
index 2b765682780d..0571d598cbf0 100644
--- a/pkgs/build-support/kernel/make-initrd-ng-tool.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
@@ -1,6 +1,7 @@
 {
   rustPlatform,
   lib,
+  inTreeCargoUpdater,
 }:
 
 rustPlatform.buildRustPackage {
@@ -10,7 +11,10 @@ rustPlatform.buildRustPackage {
   src = ./make-initrd-ng;
   cargoLock.lockFile = ./make-initrd-ng/Cargo.lock;
 
-  passthru.updateScript = ./make-initrd-ng/update.sh;
+  passthru.updateScript = inTreeCargoUpdater {
+    crateDir = ./make-initrd-ng;
+    packageFile = ./make-initrd-ng-tool.nix;
+  };
 
   meta = {
     description = "Tool for copying binaries and their dependencies";
diff --git a/pkgs/build-support/kernel/make-initrd-ng/update.sh b/pkgs/build-support/kernel/make-initrd-ng/update.sh
deleted file mode 100755
index ffc5ad3917f7..000000000000
--- a/pkgs/build-support/kernel/make-initrd-ng/update.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -p cargo -i bash
-cd "$(dirname "$0")"
-cargo update
