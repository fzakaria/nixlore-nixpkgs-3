From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beegfs-module: Add upstream patches for linux 4.14
Date: Mon, 12 Mar 2018 00:16:29 +0000
Message-ID: <36836.patch.e50e0b6a10ff@nixpkgs.nixlore.dev>
In-Reply-To: <36836@nixpkgs.nixlore.dev>
References: <36836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36836/commits/e50e0b6a10ff8f022e6c1b9e5a6612b449bd82c3
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/beegfs/kernel-module.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/beegfs/kernel-module.nix b/pkgs/os-specific/linux/beegfs/kernel-module.nix
index 4525d156159b..810ea4676af3 100644
--- a/pkgs/os-specific/linux/beegfs/kernel-module.nix
+++ b/pkgs/os-specific/linux/beegfs/kernel-module.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, which
+{ stdenv, fetchurl, fetchpatch, which
 , kmod, kernel
 } :
 
@@ -20,6 +20,19 @@ in stdenv.mkDerivation {
 
   makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/" ];
 
+  patches = [
+    # upstream patch for linux 4.14 compatibility
+    (fetchpatch {
+      url = https://git.beegfs.io/pub/v6-nightly/commit/c54ab7e0714a85bf245e71d8b6c4e15d021c3e37.diff;
+      sha256 = "1qzqnsvcl9km5z51vpsbvx5c9qrva4z09ka01nsjwxbr9mccmnx8";
+    })
+    # Fix a kernel oops during unmount introduced by 4.12
+    (fetchpatch {
+      url = https://git.beegfs.io/pub/v6-nightly/commit/0fe6a133f734183e4e21b9e8b4595593000791e7.diff;
+      sha256 = "1pf54jjvdk1a5i7hjyqcn63vy7mqyly2s74lxvcqsf14klzviqc0";
+    })
+  ];
+
   postPatch = ''
     patchShebangs ./
     find -type f -name Makefile -exec sed -i "s:/bin/bash:${stdenv.shell}:" \{} \;
@@ -41,6 +54,6 @@ in stdenv.mkDerivation {
     platforms = [ "i686-linux" "x86_64-linux" ];
     license = licenses.gpl2;
     maintainers = with maintainers; [ markuskowa ];
-    broken = versionAtLeast kernel.version "4.14";
   };
 }
+
