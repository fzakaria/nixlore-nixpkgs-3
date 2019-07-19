From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] remove unused dependencies and move $out/usr files to $out
Date: Fri, 19 Jul 2019 10:12:25 +0000
Message-ID: <65069.patch.bdbdcacbb25f@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/bdbdcacbb25fbeef9d253e0a8b586314fb3ce1e7
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 capt.nix   | 30 ++++++++++++++++++------------
 common.nix | 34 ++++++++++++++++++++--------------
 2 files changed, 38 insertions(+), 26 deletions(-)

diff --git a/capt.nix b/capt.nix
index c50959f5a662..cd0d0efea299 100644
--- a/capt.nix
+++ b/capt.nix
@@ -1,7 +1,12 @@
 {
   stdenv,
-  automake, autoconf, libtool, pkgconfig,
-  cups, glib, gnome2, atk, libxml2, popt, ghostscript,
+  autoconf,
+  automake,
+  libtool,
+  glib,
+  gnome2,
+  pkgconfig,
+  libxml2,
   cndrvcups-common
 }:
 
@@ -10,19 +15,18 @@ stdenv.mkDerivation rec {
   pname = "cndrvcups-capt";
   version = "2.71";
 
+  #TODO: fetch live source
   src = ./cndrvcups-capt-2.71;
 
-  #TODO: prune unused dependencies
   buildInputs = [
-    automake autoconf libtool pkgconfig
-    cups
+    autoconf
+    automake
     glib
-    gnome2.libglade
     gnome2.gtk
-    atk
-    libxml2.dev
-    popt
-    ghostscript
+    gnome2.libglade
+    libtool
+    pkgconfig
+
     cndrvcups-common
   ];
 
@@ -30,8 +34,6 @@ stdenv.mkDerivation rec {
   # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
 
   configurePhase = ''
-    set -xe
-
     for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3
     do
         pushd $_dir
@@ -76,6 +78,10 @@ stdenv.mkDerivation rec {
     cp -rv $out/$out/* $out
     rm -r $out/nix
 
+    ##HACK: move files from $out/usr to $out
+    cp -rv $out/usr/* $out
+    rm -r $out/usr
+
     install -dm755 $out/lib
     install -c libs/libcaptfilter.so.1.0.0  $out/lib
     install -c libs/libcaiocaptnet.so.1.0.0 $out/lib
diff --git a/common.nix b/common.nix
index c83302e63ad1..73a61d5e7632 100644
--- a/common.nix
+++ b/common.nix
@@ -1,7 +1,11 @@
 {
   stdenv,
-  automake, autoconf, libtool, pkgconfig,
-  cups, glib, gnome2, atk, libxml2, popt, ghostscript
+  autoconf,
+  automake,
+  glib,
+  gnome2,
+  libtool,
+  pkgconfig
 }:
 
 stdenv.mkDerivation rec {
@@ -9,19 +13,17 @@ stdenv.mkDerivation rec {
   pname = "cndrvcups-common";
   version = "3.21";
 
+  #TODO: fetch live source
   src = ./cndrvcups-common-3.21;
 
-  #TODO: prune unused dependencies
   buildInputs = [
-    automake autoconf libtool pkgconfig
-    cups
+    autoconf
+    automake
     glib
-    gnome2.libglade
     gnome2.gtk
-    atk
-    libxml2
-    popt
-    ghostscript
+    gnome2.libglade
+    libtool
+    pkgconfig
   ];
 
   # install directions based on arch PKGBUILD file
@@ -58,18 +60,22 @@ stdenv.mkDerivation rec {
     for _dir in buftool cngplp backend
     do
         pushd $_dir
-          DESTDIR=$out make install
+          make install DESTDIR=$out
         popd
     done
 
     pushd c3plmod_ipc
-      DESTDIR=$out LIBDIR=$out/lib make install
+      make install DESTDIR=$out LIBDIR=$out/lib
     popd
 
     ##HACK: `make install` install files to wrong directory
     cp -rv $out/$out/* $out
     rm -r $out/nix
 
+    ##HACK: move files from $out/usr to $out
+    cp -rv $out/usr/* $out
+    rm -r $out/usr
+
     install -dm755 $out/bin
     install -c -m 755 libs/c3pldrv $out/bin
     install -dm755 $out/lib
@@ -105,9 +111,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Canon CAPT driver";
+    description = "Canon CAPT driver - Common module";
     longDescription = ''
-      Canon CAPT driver
+      Canon CAPT driver (Common module)
     '';
   };
 }
