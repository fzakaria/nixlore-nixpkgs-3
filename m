From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redundant code (no change)
Date: Fri, 24 Apr 2020 00:48:57 +0000
Message-ID: <85902.patch.ec862c9f51ad@nixpkgs.nixlore.dev>
In-Reply-To: <85902@nixpkgs.nixlore.dev>
References: <85902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85902/commits/ec862c9f51addb87006e835474f7ed3bdf57a4a7
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/8.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index 167469747b41..602e072e4dfe 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -2,7 +2,7 @@
 , cups, freetype, alsaLib, cacert, perl, liberation_ttf, fontconfig, zlib, glibc
 , libX11, libICE, libXrender, libXext, libXt, libXtst, libXi, libXinerama, libXcursor, libXrandr
 , xorgproto, libxcb, xtrans, libpthreadstubs, libXau, xcbproto, libXdmcp, xcbutilkeysyms
-, autoconf, bzip2, libpng, libjpeg, giflib
+, autoconf, libpng, libjpeg, giflib
 , openjdk8-bootstrap
 , setJavaClassPath
 , headless ? false
@@ -97,7 +97,6 @@ let
         "--enable-static"
         "--disable-shared"
       ];
-      # postInstall = "rm -rf $out/lib/*.la";
     });
   libX11-static = libX11
     .overrideAttrs(oldAttrs: {
@@ -106,7 +105,6 @@ let
         "--disable-shared"
         "--enable-malloc0returnsnull"
       ];
-      # postInstall = "rm -rf $out/lib/*.la";
     });
   libpng-static = libpng
     .overrideAttrs(oldAttrs: {
@@ -122,7 +120,7 @@ let
         "--disable-shared"
       ];
     });
-  bzip2-static = bzip2.override { linkStatic = true;};
+  # bzip2-static = bzip2.override { linkStatic = true;};
 
 
   openjdk8 = stdenv.mkDerivation {
@@ -144,7 +142,7 @@ let
       gtk2 gnome_vfs GConf glib
     ] ++ lib.optionals (static) [
       autoconf
-      bzip2-static
+      # bzip2-static
       freetype-static
       glibc
       glibc.static
@@ -191,7 +189,7 @@ let
       substituteInPlace configure --replace /bin/bash "${bash}/bin/bash"
       substituteInPlace hotspot/make/linux/adlc_updater --replace /bin/sh "${stdenv.shell}"
       substituteInPlace hotspot/make/linux/makefiles/dtrace.make --replace /usr/include/sys/sdt.h "/no-such-path"
-      '';
+    '';
 
     configureFlags = [
       "--with-boot-jdk=${openjdk8-bootstrap.home}"
@@ -206,7 +204,7 @@ let
       "--disable-freetype-bundling"
       "--with-zlib=system"
       "--with-giflib=system"
-    ] ++ lib.optionals static [
+     ] ++ lib.optionals static [
       "--enable-static-build=yes"
       "--verbose"
       "--host=${stdenv.hostPlatform.system}"
@@ -307,7 +305,7 @@ let
       if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out/lib/openjdk; fi
       EOF
     '';
-/*
+
     postFixup = ''
       # Build the set of output library directories to rpath against
       LIBDIRS=""
@@ -326,7 +324,7 @@ let
         done
       done
     '';
-*/
+
     disallowedReferences = [ openjdk8-bootstrap ];
 
     meta = with lib; {
