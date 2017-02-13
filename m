From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Mon, 13 Feb 2017 11:26:00 +0000
Message-ID: <8849.c279360747@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-279360747
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build wineMinimal with:
```diff
diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
index 66ea152..9a53489 100644
--- a/pkgs/misc/emulators/wine/base.nix
+++ b/pkgs/misc/emulators/wine/base.nix
@@ -3,14 +3,12 @@
   pkgconfig, fontforge, makeWrapper, flex, bison,
   supportFlags,
   buildScript ? null, configureFlags ? ""
+  ,llvmPackages_39,darwin
 }:
 
-assert stdenv.isLinux;
-assert stdenv.cc.cc.isGNU or false;
-
 with import ./util.nix { inherit lib; };
 
-stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
+llvmPackages_39.stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
   builder = buildScript;
 }) // rec {
   inherit name src configureFlags;
@@ -21,6 +19,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
 
   buildInputs = toBuildInputs pkgArches (with supportFlags; (pkgs:
   [ pkgs.freetype ]
+  ++ (with darwin.apple_sdk.frameworks; [CoreServices Cocoa ForceFeedback]) ++ [ darwin.CF ]
   ++ lib.optional pngSupport             pkgs.libpng
   ++ lib.optional jpegSupport            pkgs.libjpeg
   ++ lib.optional cupsSupport            pkgs.cups
diff --git a/pkgs/misc/emulators/wine/packages.nix b/pkgs/misc/emulators/wine/packages.nix
index a786bab..2578e45 100644
--- a/pkgs/misc/emulators/wine/packages.nix
+++ b/pkgs/misc/emulators/wine/packages.nix
@@ -5,22 +5,15 @@
 
 let src = lib.getAttr wineRelease (callPackage ./sources.nix {});
 in with src; {
-  wine32 = callPackage_i686 ./base.nix {
+  wine32 = callPackage ./base.nix {
     name = "wine-${version}";
     inherit src version supportFlags;
-    pkgArches = [ pkgsi686Linux ];
-    geckos = [ gecko32 ];
-    monos =  [ mono ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-  };
-  wine64 = callPackage ./base.nix {
-    name = "wine64-${version}";
-    inherit src version supportFlags;
     pkgArches = [ pkgs ];
     geckos = [ gecko64 ];
     monos =  [ mono ];
     configureFlags = [ "--enable-win64" ];
-    platforms = [ "x86_64-linux" ];
+    #configureFlags = [ "--without-pthread" "--without-x" "--without-freetype" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
   wineWow = callPackage ./base.nix {
     name = "wine-wow-${version}";
```
However the resulting wine segfaults on start. When I remove ```--enable-win64``` I able to get through configure until it fails during make:
```
ld: warning: ignoring file /nix/store/hv9riig5pilb7fh8gmk2sn70nlj7srr1-Libsystem-osx-10.11.6/lib/libSystem.dylib, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/hv9riig5pilb7fh8gmk2sn70nlj7srr1-Libsystem-osx-10.11.6/lib/libSystem.dylib
ld: warning: ignoring file /nix/store/k3dvpyc0h334drbbh8kk5cwxy4fyrysf-clang-3.9.1/bin/../lib/clang/3.9.1/lib/darwin/libclang_rt.osx.a, missing required architecture i386 in file /nix/store/k3dvpyc0h334drbbh8kk5cwxy4fyrysf-clang-3.9.1/bin/../lib/clang/3.9.1/lib/darwin/libclang_rt.osx.a (2 slices)
Undefined symbols for architecture i386:
<snip>
```
I looked into libSystem and it's problem is that it gets "re-exported" in [pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix](https://github.com/NixOS/nixpkgs/blob/b69f568f4c3ebaf48a7f66b0f051d28157a61afb/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix)
```
% file /nix/store/hv9riig5pilb7fh8gmk2sn70nlj7srr1-Libsystem-osx-10.11.6/lib/libSystem.dylib
/nix/store/hv9riig5pilb7fh8gmk2sn70nlj7srr1-Libsystem-osx-10.11.6/lib/libSystem.dylib: Mach-O 64-bit dynamically linked shared library x86_64                                                                               
% file /usr/lib/libSystem.dylib 
/usr/lib/libSystem.dylib: Mach-O universal binary with 2 architectures
/usr/lib/libSystem.dylib (for architecture i386):	Mach-O dynamically linked shared library i386
/usr/lib/libSystem.dylib (for architecture x86_64):	Mach-O 64-bit dynamically linked shared library x86_64
```
Perhaps this can be resolved with bringing universal binaries back into the picture somehow.
