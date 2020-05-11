From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvi: fix linux build
Date: Mon, 11 May 2020 09:24:13 +0000
Message-ID: <87590.patch.e4d74a63628f@nixpkgs.nixlore.dev>
In-Reply-To: <87590@nixpkgs.nixlore.dev>
References: <87590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87590/commits/e4d74a63628f455e176df2b13dd4932969f26bf4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/nvi/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/nvi/default.nix b/pkgs/applications/editors/nvi/default.nix
index e28b2b43061e..03022fe95148 100644
--- a/pkgs/applications/editors/nvi/default.nix
+++ b/pkgs/applications/editors/nvi/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, ncurses }:
+{ fetchurl, stdenv, ncurses, musl }:
 
 stdenv.mkDerivation {
   name = "nvi-1.79";
@@ -16,20 +16,25 @@ stdenv.mkDerivation {
 
   # nvi tries to write to a usual tmp directory (/var/tmp),
   # so we will force it to use /tmp.
-  patchPhase = ''
+  postPatch = ''
     sed -i build/configure \
       -e s@vi_cv_path_preserve=no@vi_cv_path_preserve=/tmp/vi.recover@ \
       -e s@/var/tmp@@ \
       -e s@-lcurses@-lncurses@
+  '' + stdenv.lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
+    cat ${stdenv.lib.getDev musl}/include/stropts.h | grep -v 'int ioctl' > include/sys/stropts.h
   '';
 
   configurePhase = ''
+    runHook preConfigure
     mkdir mybuild
     cd mybuild
     ../build/configure --prefix=$out --disable-curses
+    runHook postConfigure
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share/vi/catalog
     for a in dutch english french german ru_SU.KOI8-R spanish swedish; do
       cp ../catalog/$a $out/share/vi/catalog
@@ -45,6 +50,7 @@ stdenv.mkDerivation {
     ln -s $out/share/man/man1/nvi.1 $out/share/man/man1/ex
     ln -s $out/share/man/man1/nvi.1 $out/share/man/man1/view
     ln -s $out/bin/{,vi-}nvi # create a symlink so that all vi(m) users will find it
+    runHook postInstall
   '';
 
   meta = {
