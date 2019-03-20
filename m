From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Wed, 20 Mar 2019 10:49:20 +0000
Message-ID: <57939.c474779382@nixpkgs.nixlore.dev>
In-Reply-To: <57939@nixpkgs.nixlore.dev>
References: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939#issuecomment-474779382
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need to track down where the impurity occurs. Can you enable sandboxing in /etc/nix/nix.conf?
Maybe we can find the impurity via something like this:
```
diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index 3a34d14f8ad..68690302433 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, makeWrapper, fetchurl, requireFile, perl, ncurses5, expat, python27, zlib
 , gcc48, gcc49, gcc5, gcc6, gcc7
-, xorg, gtk2, gdk_pixbuf, glib, fontconfig, freetype, unixODBC, alsaLib, glibc
+, xorg, gtk2, gdk_pixbuf, glib, fontconfig, freetype, unixODBC, alsaLib, glibc, strace
 }:
 
 let
@@ -39,7 +39,7 @@ let
 
       outputs = [ "out" "lib" "doc" ];
 
-      nativeBuildInputs = [ perl makeWrapper ];
+      nativeBuildInputs = [ perl strace makeWrapper ];
       buildInputs = [ gdk_pixbuf ]; # To get $GDK_PIXBUF_MODULE_FILE via setup-hook
       runtimeDependencies = [
         ncurses5 expat python zlib glibc
@@ -152,6 +152,7 @@ let
       in ''
         # Smoke test binaries
         pushd $out/bin
+        strace -f ./cuda-gdb --version
         for f in *; do
           case $f in
             crt)                           continue;;
```
It might also help to put `python` in the `buildInputs`....
