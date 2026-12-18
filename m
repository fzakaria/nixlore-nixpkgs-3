From: "Kev" <36553759+forkymcforkface@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.packages.xpad-noone: 0-unstable-2024-01-10 -> 0-unstable-2026-12-18
Date: Fri, 18 Dec 2026 08:47:49 +0000
Message-ID: <604102.patch.869d7ebc429c@nixpkgs.nixlore.dev>
In-Reply-To: <604102@nixpkgs.nixlore.dev>
References: <604102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604102/commits/869d7ebc429c3d1306f53c3e8c3e9d8b6384b6f4
X-GitHub-Login: forkymcforkface
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpad-noone/default.nix | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
index c5cd3f035417..1a41092343c9 100644
--- a/pkgs/os-specific/linux/xpad-noone/default.nix
+++ b/pkgs/os-specific/linux/xpad-noone/default.nix
@@ -2,20 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   kernel,
   kernelModuleMakeFlags,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpad-noone";
-  version = "0-unstable-2024-01-10";
+  version = "0-unstable-2026-12-18";
 
   src = fetchFromGitHub {
-    owner = "medusalix";
+    owner = "forkymcforkface";
     repo = finalAttrs.pname;
-    tag = "c3d1610";
-    hash = "sha256-jDRyvbU9GsnM1ARTuwnoD7ZXlfBxne13UpSKRo7HHSY=";
+    rev = "f5b82c75932dd99d5041e25b6de2a58d3cd2a076";
+    hash = "sha256-xhu6KleoYvkAMlK/6sn4zgZ1voAttAN+PXJ2CkVomfg=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -28,17 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     "INSTALL_MOD_DIR=kernel/drivers/xpad-noone"
   ];
 
-  patches = [
-    # https://github.com/medusalix/xpad-noone/pull/9
-    (fetchpatch2 {
-      name = "remove-usage-of-deprecated-ida-simple-xx-api.patch";
-      url = "https://github.com/medusalix/xpad-noone/commit/e0f6ad5f2fabd5f8e74796a87154c92c8e9b6068.patch";
-      hash = "sha256-7Ye/rd51RpzThgts8R5RT0CRVvx5bKmy5i0KPidic30=";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace Makefile --replace-fail "/lib/modules/\$(shell uname -r)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    substituteInPlace Makefile --replace-fail "/lib/modules/\$(KVERSION)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   '';
 
   installTargets = [ "modules_install" ];
@@ -53,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "https://github.com/medusalix/xpad-noone";
+    homepage = "https://github.com/forkymcforkface/xpad-noone";
     description = "Xpad driver from the Linux kernel with support for Xbox One controllers removed";
     license = with lib.licenses; [
       gpl2Only
