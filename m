From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gst-python: update to 1.4.0, build with python3
Date: Thu, 06 Nov 2014 13:53:51 +0000
Message-ID: <4858.patch.5035c6147de3@nixpkgs.nixlore.dev>
In-Reply-To: <4858@nixpkgs.nixlore.dev>
References: <4858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4858/commits/5035c6147de3a7853aad8528f5d0d355b5bab8b5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/default.nix           |  7 ++++--
 .../libraries/gstreamer/python/default.nix    | 24 +++++++++----------
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 4796ce078dfb..c43dede4fc29 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -1,4 +1,4 @@
-{ callPackage }:
+{ callPackage, python3Packages }:
 
 rec {
   gstreamer = callPackage ./core { };
@@ -13,7 +13,10 @@ rec {
 
   gst-libav = callPackage ./libav { inherit gst-plugins-base; };
 
-  gst-python = callPackage ./python { inherit gst-plugins-base gstreamer; };
+  gst-python = callPackage ./python {
+    inherit gstreamer;
+    pythonPackages = python3Packages;
+  };
 
   gnonlin = callPackage ./gnonlin { inherit gst-plugins-base; };
 
diff --git a/pkgs/development/libraries/gstreamer/python/default.nix b/pkgs/development/libraries/gstreamer/python/default.nix
index a91b5d81bb32..76425a8252a9 100644
--- a/pkgs/development/libraries/gstreamer/python/default.nix
+++ b/pkgs/development/libraries/gstreamer/python/default.nix
@@ -1,30 +1,30 @@
-{ fetchurl, stdenv, pkgconfig, python, gstreamer
-  , gst-plugins-base, pygtk, pygobject3
+{ stdenv, fetchurl, pkgconfig
+, gstreamer, pythonPackages
+, ncurses
 }:
 
 stdenv.mkDerivation rec {
   name = "gst-python-1.4.0";
 
   src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-python/${name}.tar.xz"
-      "mirror://gentoo/distfiles/${name}.tar.xz"
-      ];
+    url = "${meta.homepage}/src/gst-python/${name}.tar.xz";
     sha256 = "0gixsp46mv7fvhk669q60wfk9w2lc02sdb1qipq066xlrqlhrr5i";
   };
 
   patches = [ ./different-path-with-pygobject.patch ];
 
-  buildInputs =
-    [ pkgconfig gst-plugins-base pygtk pygobject3 ]
-    ;
+  buildInputs = with pythonPackages; [
+    pkgconfig gstreamer python pygobject3
+    ncurses # FIXME: needed for linking with libpython3.4m.so
+  ];
 
   preConfigure = ''
-    export configureFlags="$configureFlags --with-pygi-overrides-dir=$out/lib/${python.libPrefix}/site-packages/gi/overrides"
+    export configureFlags="\
+      --with-pygi-overrides-dir=\
+        $out/lib/${pythonPackages.python.libPrefix}/site-packages/gi/overrides\
+    "
   '';
 
-  propagatedBuildInputs = [ gstreamer python ];
-
   meta = {
     homepage = http://gstreamer.freedesktop.org;
 
