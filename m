From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wine: include ARM64EC when building aarch64
Date: Sun, 06 Dec 2026 13:55:29 +0000
Message-ID: <598316.patch.f4fe4e1972cc@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316/commits/f4fe4e1972cce03ee82444aaa7ba0f50f5fadca5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix     |  8 ++++++++
 pkgs/applications/emulators/wine/packages.nix | 11 +++++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index fa63f75b8847..2ee370d9a0b0 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  buildPackages,
   pkgArches,
   makeSetupHook,
   pname,
@@ -289,6 +290,13 @@ stdenv.mkDerivation (
       ]
       ++ lib.optionals smartcardSupport [ "--with-pcsclite" ];
 
+    preConfigure =
+      # Using `strip` from GNU binutils breaks ARM64EC binaries when they are stripped. Use `strip` from LLVM instead.
+      lib.optionalString (stdenv.hostPlatform.isAarch64 && stdenv.cc.bintools.isGNU) ''
+        export STRIP=${lib.getExe' buildPackages.llvmPackages.bintools "strip"};
+        appendToVar configureFlags "STRIP=$STRIP"
+      '';
+
     # Wine locates a lot of libraries dynamically through dlopen().  Add
     # them to the RPATH so that the user doesn't have to set them in
     # LD_LIBRARY_PATH.
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index a8ffa008231a..76f400144b3a 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -28,6 +28,10 @@ let
     mono
     ;
 
+  # Building for ARM64EC using MinGW is only supported in Wine 11.15 and newer.
+  # See: https://gitlab.winehq.org/wine/wine/-/releases/wine-11.15`
+  arm64ecArch = lib.optionalString (lib.versionAtLeast version "11.15") "arm64ec,";
+
   llvm-mingw = callPackage ./llvm-mingw.nix { };
 
   # Args to pass through to base.nix (support flags, etc.)
@@ -79,7 +83,10 @@ in
       mingwGccs = with pkgsCross; [ mingw-msvcrt-x86_64.buildPackages.gcc ];
       monos = [ mono ];
       configureFlags =
-        if pkgs.stdenv.hostPlatform.isAarch64 then [ "--enable-archs=aarch64" ] else [ "--enable-win64" ];
+        if pkgs.stdenv.hostPlatform.isAarch64 then
+          [ "--enable-archs=${arm64ecArch}aarch64" ]
+        else
+          [ "--enable-win64" ];
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
@@ -134,7 +141,7 @@ in
       monos = [ mono ];
       configureFlags =
         if pkgs.stdenv.hostPlatform.isAarch64 then
-          [ "--enable-archs=aarch64,x86_64,i386" ]
+          [ "--enable-archs=${arm64ecArch}aarch64,x86_64,i386" ]
         else
           [ "--enable-archs=x86_64,i386" ];
       platforms = [
