From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] uboot: Make it build
Date: Sat, 28 Oct 2017 00:07:22 +0000
Message-ID: <30882.patch.c4dbc382660f@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/c4dbc382660fffd14caff53d5921f823d33c5775
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that u-boot has a bug wherein it fails to link when configured with
allnoconfig. The easiest workaround is just to configure such that the needed
objects are built.
---
 pkgs/misc/uboot/default.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 2f888b9fe523..181e2e6874fb 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -4,13 +4,14 @@
 
 let
   buildUBoot = { targetPlatforms
-            , filesToInstall
-            , installDir ? "$out"
-            , defconfig
+               , filesToInstall
+               , installDir ? "$out"
+               , defconfig
             , extraMakeFlags ? []
-            , extraMeta ? {}
-            , ... } @ args:
-           stdenv.mkDerivation (rec {
+               , extraMeta ? {}
+               , otherConfig ? ""
+               , ... } @ args:
+            stdenv.mkDerivation (rec {
 
     name = "uboot-${defconfig}-${version}";
     version = "2017.09";
@@ -50,7 +51,10 @@ let
     makeFlags = [ "DTC=dtc" ] ++ extraMakeFlags;
 
     configurePhase = ''
-      make ${defconfig}
+      make $makeFlags ${defconfig}
+      # Apply otherConfig
+      echo "${otherConfig}" >> .config
+      make $makeFlags oldconfig
     '';
 
     installPhase = ''
@@ -88,6 +92,16 @@ in rec {
 
   ubootTools = buildUBoot rec {
     defconfig = "allnoconfig";
+    # This is necessary otherwise the build fails with undefined symbols at link-time.
+    # This is likely a bug in u-boot.
+    otherConfig = ''
+      CONFIG_FIT=y
+      CONFIG_FIT_SIGNATURE=y
+      CONFIG_FIT_ENABLE_SHA256_SUPPORT=y
+      CONFIG_FIT_VERBOSE=y
+      CONFIG_FIT_BEST_MATCH=y
+      CONFIG_SPL_RSA=y
+    '';
     installDir = "$out/bin";
     buildFlags = "tools NO_SDL=1";
     dontStrip = false;
