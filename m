From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] gst-python: Remove package and all references.
Date: Tue, 07 Aug 2012 10:32:32 +0000
Message-ID: <90.patch.fdabf99c24f9@nixpkgs.nixlore.dev>
In-Reply-To: <90@nixpkgs.nixlore.dev>
References: <90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90/commits/fdabf99c24f9a20fa01d38d764bb0516b47aa8a9
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out earlier, gst-python will become obsolete in GStreamer 1.0 and as
we already build the main GStreamer with its Python library, we won't need
gst-python anymore.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../libraries/farsight2/default.nix           |  4 +--
 .../libraries/farstream/default.nix           |  4 +--
 .../gstreamer/gst-python/default.nix          | 30 -------------------
 .../libraries/telepathy/farstream/default.nix |  4 +--
 pkgs/top-level/all-packages.nix               |  4 +--
 5 files changed, 7 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/libraries/gstreamer/gst-python/default.nix

diff --git a/pkgs/development/libraries/farsight2/default.nix b/pkgs/development/libraries/farsight2/default.nix
index cbb21073685c..f0e45298de00 100644
--- a/pkgs/development/libraries/farsight2/default.nix
+++ b/pkgs/development/libraries/farsight2/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, libnice, pkgconfig, python, gstreamer, gst_plugins_base
-, pygobject, gst_python, gupnp_igd }:
+, pygobject, gupnp_igd }:
 
 stdenv.mkDerivation rec {
   name = "farsight2-0.0.31";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "16qz4x14rdycm4nrn5wx6k2y22fzrazsbmihrxdwafx9cyf23kjm";
   };
 
-  buildInputs = [ libnice python pygobject gst_python gupnp_igd ];
+  buildInputs = [ libnice python pygobject gupnp_igd ];
 
   buildNativeInputs = [ pkgconfig ];
 
diff --git a/pkgs/development/libraries/farstream/default.nix b/pkgs/development/libraries/farstream/default.nix
index b2b8ca6255b1..985715de609c 100644
--- a/pkgs/development/libraries/farstream/default.nix
+++ b/pkgs/development/libraries/farstream/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, libnice, pkgconfig, python, gstreamer, gst_plugins_base
-, pygobject, gst_python, gupnp_igd }:
+, pygobject, gupnp_igd }:
 
 stdenv.mkDerivation rec {
   name = "farstream-0.1.2";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "1nbkbvq959f70zhr03fwdibhs0sbf1k7zmbz9w99vda7gdcl0nps";
   };
 
-  buildInputs = [ libnice python pygobject gst_python gupnp_igd ];
+  buildInputs = [ libnice python pygobject gupnp_igd ];
 
   buildNativeInputs = [ pkgconfig ];
 
diff --git a/pkgs/development/libraries/gstreamer/gst-python/default.nix b/pkgs/development/libraries/gstreamer/gst-python/default.nix
deleted file mode 100644
index fedb44068eb8..000000000000
--- a/pkgs/development/libraries/gstreamer/gst-python/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, python, gstreamer
-  , gst_plugins_base, pygtk
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-python-0.10.19";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-python/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "956f81a8c15daa3f17e688a0dc5a5d18a3118141066952d3b201a6ac0c52b415";
-  };
-
-  buildInputs =
-    [ pkgconfig gst_plugins_base pygtk ]
-    ;
-
-  propagatedBuildInputs = [ gstreamer python ];
- 
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "Python bindings for GStreamer";
-
-    license = "LGPLv2+";
-  };
-}
-
diff --git a/pkgs/development/libraries/telepathy/farstream/default.nix b/pkgs/development/libraries/telepathy/farstream/default.nix
index a183737dc9b2..e5791fc35605 100644
--- a/pkgs/development/libraries/telepathy/farstream/default.nix
+++ b/pkgs/development/libraries/telepathy/farstream/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, telepathy_glib, farstream, gst_plugins_base, dbus_glib
-, pkgconfig, libxslt, python, gstreamer, gst_python, pygobject }:
+, pkgconfig, libxslt, python, gstreamer, pygobject }:
 
 stdenv.mkDerivation rec {
   name = "${pname}-0.2.3";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "1a163gk9y3ckabm4a43lxc5a7j2s42hykbwr6r7b5mlfyqq8myx1";
   };
 
-  buildInputs = [ gst_plugins_base gst_python pygobject ];
+  buildInputs = [ gst_plugins_base pygobject ];
 
   propagatedBuildInputs = [ dbus_glib farstream telepathy_glib gstreamer ];
   buildNativeInputs = [ pkgconfig python libxslt];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 133d9be1b9b5..5aee9e1f8136 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3744,7 +3744,7 @@ let
   mpfr = callPackage ../development/libraries/mpfr { };
 
   gst_all = {
-    inherit (pkgs) gstreamer gnonlin gst_python qt_gstreamer;
+    inherit (pkgs) gstreamer gnonlin qt_gstreamer;
     gstPluginsBase = pkgs.gst_plugins_base;
     gstPluginsBad = pkgs.gst_plugins_bad;
     gstPluginsGood = pkgs.gst_plugins_good;
@@ -3764,8 +3764,6 @@ let
 
   gst_ffmpeg = callPackage ../development/libraries/gstreamer/gst-ffmpeg {};
 
-  gst_python = callPackage ../development/libraries/gstreamer/gst-python {};
-
   gnonlin = callPackage ../development/libraries/gstreamer/gnonlin {};
 
   qt_gstreamer = callPackage ../development/libraries/gstreamer/qt-gstreamer {};
