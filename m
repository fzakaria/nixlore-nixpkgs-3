From: "Nathan Gill" <n@ngill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack: 5.0.0 -> 5.0.1
Date: Thu, 24 Dec 2026 11:05:41 +0000
Message-ID: <606857.patch.e0d237d2a7f7@nixpkgs.nixlore.dev>
In-Reply-To: <606857@nixpkgs.nixlore.dev>
References: <606857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606857/commits/e0d237d2a7f7dd88ff23d05b7b1c6fec3c66c97e
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mark as broken for cross-compilation due to `tilemap` build helper

https://github.com/NetHack/NetHack/releases/tag/NetHack-5.0.1_Release
---
 pkgs/by-name/ne/nethack/package.nix | 59 ++++++++++++-----------------
 1 file changed, 25 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 37e5507a37d0..93e69a54cb99 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -14,6 +14,8 @@
   libxaw,
   libxext,
   libxpm,
+  libxft,
+  fontconfig,
   bdftopcf,
   mkfontdir,
   xset,
@@ -28,9 +30,9 @@
 let
   hint =
     if stdenv.hostPlatform.isLinux then
-      "linux.500"
+      "linux.501"
     else if stdenv.hostPlatform.isDarwin then
-      "macos.500"
+      "macos.501"
     else
       "unix";
   userDir = "~/.config/nethack";
@@ -51,7 +53,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.0.0";
+  version = "5.0.1";
   pname =
     if x11Mode then
       "nethack-x11"
@@ -64,21 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://nethack.org/download/${finalAttrs.version}/nethack-${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }-src.tgz";
-    sha256 = "sha256-KVm3iGqsdhhbkK6gyfgNFDQ/YE3grpaz3Sp2D3qzvek=";
+    hash = "sha256-TPIBvRhxrjEk0V6+fUGJrwOgkJoTpST0Ljg+b7YQdF4=";
   };
 
-  postUnpack =
-    let
-      lua548 = fetchurl {
-        url = "https://www.lua.org/ftp/lua-5.4.8.tar.gz";
-        hash = "sha256-TxjdrhVOeT5G7qtyfFnvHAwMK3ROe5QhlxDXb1MGKa4=";
-      };
-    in
-    ''
-      mkdir -p NetHack-${finalAttrs.version}/lib
-      tar zxf ${lua548} -C NetHack-${finalAttrs.version}/lib
-    '';
-
   buildInputs = [
     ncurses
   ]
@@ -86,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxaw
     libxext
     libxpm
+    libxft
+    fontconfig
   ]
   ++ lib.optionals qtMode [
     gzip
@@ -112,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "PREFIX=$(out)"
+    "WANT_SHARED_INSTALL=1"
     "WANT_WIN_TTY=1"
     "WANT_WIN_CURSES=1"
     "WANT_DEFAULT=curses"
@@ -134,38 +127,35 @@ stdenv.mkDerivation (finalAttrs: {
       -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
       -e 's,NHCFLAGS+=-DCOMPRESS[^ ]*,NHCFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
         -DCOMPRESS_EXTENSION=\\".gz\\",' \
-      -i sys/unix/hints/linux.500
-    sed \
-      -E 's/^(GDBPATH|GREPPATH)/#\1/' \
-      -i sys/unix/sysconf
+      -i sys/unix/hints/linux.501
     sed \
-      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
-      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
       -e 's,^CFLAGS+=-DCRASHREPORT,#CFLAGS+=-DCRASHREPORT,' \
       -e 's,^NHCFLAGS+=-DGREPPATH,#NHCFLAGS+=-DGREPPATH,' \
-      -e 's,/usr/bin/true,${coreutils}/bin/true,g' \
       -e 's,NHCFLAGS+=-DCOMPRESS[^ ]*,NHCFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
         -DCOMPRESS_EXTENSION=\\".gz\\",' \
-      -i sys/unix/hints/macOS.500
-    sed -e '/define CHDIR/d' \
-        -i include/config.h
+      -i sys/unix/hints/macOS.501
     sed \
-      -e 's,AR=.*,AR := $(AR) rcu,' \
-      -e 's,RANLIB=.*,RANLIB := $(RANLIB),' \
-      -i lib/lua-5.4.8/src/Makefile
+      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
+      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
+      -e 's,/usr/bin/true,${coreutils}/bin/true,g' \
+      -i sys/unix/hints/include/dirs-perms.501
     sed \
-      -e 's,AR =.*,AR := $(AR),' \
-      -i sys/unix/Makefile.src
+      -E 's/^(GDBPATH|GREPPATH)/#\1/' \
+      -i sys/unix/sysconf
+    sed -e '/define CHDIR/d' \
+        -i include/config.h
+    sed -e 's,AR=.*,AR := $(AR) rcu,' \
+      -i nhlua/lua/src/Makefile
     ${lib.optionalString qtMode ''
       sed \
         -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
         -e 's,PKG_CONFIG_PATH=$(QTDIR)/lib/pkgconfig,,' \
-      -i sys/unix/hints/linux.500
+      -i sys/unix/hints/linux.501
       sed \
         -e 's,^endif   # QTDIR,endif   # QTDIR \
               QTDIR=${qt5.qtbase.dev},' \
         -e 's,PKG_CONFIG_PATH=$(QTDIR)/lib/pkgconfig,,' \
-        -i sys/unix/hints/macOS.500
+        -i sys/unix/hints/macOS.501
     ''}
     ${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform)
       # If we're cross-compiling, replace the paths to the data generation tools
@@ -181,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
           -i sys/unix/Makefile.*
         sed \
           -e 's,pkg-config,$(PKG_CONFIG),' \
-          -i sys/unix/hints/linux.500
+          -i sys/unix/hints/linux.501
       ''
     }
   '';
@@ -276,6 +266,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://nethack.org/";
     license = lib.licenses.ngpl;
     platforms = lib.platforms.unix;
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
     maintainers = with lib.maintainers; [ olduser101 ];
     mainProgram =
       if x11Mode then
