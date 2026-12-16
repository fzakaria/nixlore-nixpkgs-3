From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidndkPkgs, cc-wrapper: don't redefine __ANDROID_API__
Date: Wed, 16 Dec 2026 13:25:20 +0000
Message-ID: <603199.patch.c91d8c244c8e@nixpkgs.nixlore.dev>
In-Reply-To: <603199@nixpkgs.nixlore.dev>
References: <603199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603199/commits/c91d8c244c8e73bc57cce2cf4d1f2959042a37cf
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a versioned target triple, clang defines __ANDROID_API__ itself.
Passing -D__ANDROID_API__ on top makes it warn about a macro
redefinition on every compile.
---
 pkgs/build-support/cc-wrapper/default.nix            | 2 +-
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 7e1d3fe5edcc..cf4dc9393c6d 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -975,7 +975,7 @@ stdenvNoCC.mkDerivation {
       done
     ''
 
-    + optionalString targetPlatform.isAndroid ''
+    + optionalString (targetPlatform.isAndroid && !targetPlatform.useAndroidPrebuilt) ''
       echo "-D__ANDROID_API__=${targetPlatform.androidSdkVersion}" >> $out/nix-support/cc-cflags
     ''
 
diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index ccdff92fc83a..b64af48446cb 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -175,7 +175,6 @@ else
       bintools = binutils;
       libc = targetAndroidndkPkgs.libraries;
       extraBuildCommands = ''
-        echo "-D__ANDROID_API__=${stdenv.targetPlatform.androidSdkVersion}" >> $out/nix-support/cc-cflags
         # Android needs executables linked with -pie since version 5.0
         # Use -fPIC for compilation, and link with -pie if no -shared flag used in ldflags
         echo "-target ${targetInfo.triple}${androidSdkVersion} -fPIC" >> $out/nix-support/cc-cflags
