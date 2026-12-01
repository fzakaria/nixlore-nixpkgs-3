From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] wine: add LLVM as an option for MinGW support
Date: Tue, 01 Dec 2026 15:42:17 +0000
Message-ID: <596152.patch.ca45a04c2aa9@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/ca45a04c2aa9c15ab0c745e9113815439d05c3e5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201154217.-2gACKmbZFAR3P0WW4oUVTERWSK3166-b334LnFVzNI@z>

---
 pkgs/applications/emulators/wine/base.nix     |  9 ++++++--
 pkgs/applications/emulators/wine/default.nix  |  1 +
 pkgs/applications/emulators/wine/packages.nix | 23 ++++++++-----------
 3 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index e02bb8a788b7..0c4ae87e9a06 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -14,6 +14,7 @@
   flex,
   fontforge,
   gettext,
+  llvm-mingw,
   makeBinaryWrapper,
   pkg-config,
   nixosTests,
@@ -60,6 +61,7 @@
   sdlSupport ? false,
   usbSupport ? false,
   mingwSupport ? stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64,
+  llvmSupport ? stdenv.hostPlatform.isAarch64,
   waylandSupport ? false,
   x11Support ? false,
   ffmpegSupport ? false,
@@ -149,7 +151,10 @@ stdenv.mkDerivation (
       ]
       ++ lib.optional gettextSupport gettext
       ++ lib.optionals mingwSupport (
-        mingwGccs ++ lib.optional stdenv.hostPlatform.isDarwin setupHookDarwin
+        if llvmSupport then
+          [ llvm-mingw ]
+        else
+          mingwGccs ++ lib.optional stdenv.hostPlatform.isDarwin setupHookDarwin
       );
 
     buildInputs =
@@ -303,7 +308,7 @@ stdenv.mkDerivation (
     env.NIX_CFLAGS_COMPILE = "";
 
     # Wine uses, e.g., `arm64ec-windows` instead of `arm64ec-w64-mingw32`, which causes tons of wrapper warnings.
-    env.NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = stdenv.hostPlatform.isAarch64;
+    env.NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = llvmSupport;
 
     # Don't shrink the ELF RPATHs in order to keep the extra RPATH
     # elements specified above.
diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 07ee1ec83771..b37aadcdcefe 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -46,6 +46,7 @@ args@{
   sdlSupport ? false,
   usbSupport ? false,
   mingwSupport ? stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64,
+  llvmSupport ? stdenv.hostPlatform.isAarch64,
   waylandSupport ? false,
   x11Support ? false,
   ffmpegSupport ? false,
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 160bf7e8536e..a8ffa008231a 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -59,6 +59,7 @@ in
         ;
       pkgArches = [ pkgsi686Linux ];
       geckos = [ gecko32 ];
+      inherit llvm-mingw;
       mingwGccs = with pkgsCross; [ mingw-msvcrt-i686.buildPackages.gcc ];
       monos = [ mono ];
       platforms = [
@@ -73,12 +74,9 @@ in
       pname = "wine64";
       inherit version patches;
       pkgArches = [ pkgs ];
-      mingwGccs =
-        if pkgs.stdenv.hostPlatform.isAarch64 then
-          [ llvm-mingw ]
-        else
-          with pkgsCross; [ mingw-msvcrt-x86_64.buildPackages.gcc ];
       geckos = [ gecko64 ];
+      inherit llvm-mingw;
+      mingwGccs = with pkgsCross; [ mingw-msvcrt-x86_64.buildPackages.gcc ];
       monos = [ mono ];
       configureFlags =
         if pkgs.stdenv.hostPlatform.isAarch64 then [ "--enable-archs=aarch64" ] else [ "--enable-win64" ];
@@ -103,6 +101,7 @@ in
         gecko32
         gecko64
       ];
+      inherit llvm-mingw;
       mingwGccs = with pkgsCross; [
         mingw-msvcrt-i686.buildPackages.gcc
         mingw-msvcrt-x86_64.buildPackages.gcc
@@ -126,16 +125,12 @@ in
       inherit version patches;
       mingwSupport = true; # Required because we request "--enable-archs=x86_64"
       pkgArches = [ pkgs ];
-      mingwGccs =
-        if pkgs.stdenv.hostPlatform.isAarch64 then
-          [ llvm-mingw ]
-        else
-          with pkgsCross;
-          [
-            mingw-msvcrt-i686.buildPackages.gcc
-            mingw-msvcrt-x86_64.buildPackages.gcc
-          ];
       geckos = [ gecko64 ];
+      inherit llvm-mingw;
+      mingwGccs = with pkgsCross; [
+        mingw-msvcrt-i686.buildPackages.gcc
+        mingw-msvcrt-x86_64.buildPackages.gcc
+      ];
       monos = [ mono ];
       configureFlags =
         if pkgs.stdenv.hostPlatform.isAarch64 then
