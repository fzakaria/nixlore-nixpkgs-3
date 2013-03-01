From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] gst-python: Remove package and all references.
Date: Fri, 01 Mar 2013 22:41:59 +0000
Message-ID: <350.patch.419e6c064af9@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/419e6c064af923dac3806309842cec206e1d5d3d
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out earlier, gst-python will become obsolete in GStreamer 1.0 and as
we already build the main GStreamer with its Python library, we won't need
gst-python anymore.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../instant-messengers/gajim/default.nix      |  2 +-
 .../libraries/farsight2/default.nix           |  4 +--
 .../libraries/farstream/default.nix           |  4 +--
 .../gstreamer/gst-python/default.nix          | 30 -------------------
 .../libraries/telepathy/farstream/default.nix |  4 +--
 pkgs/top-level/all-packages.nix               |  6 ++--
 6 files changed, 9 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/libraries/gstreamer/gst-python/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index 1def7e2b1f01..45bc6482009b 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -9,7 +9,7 @@ let
     libXt xproto libXext xextproto libX11 gtkspell aspell
     scrnsaverproto pycrypto pythonDBus pythonSexy 
     docutils pyasn1 farstream gst_plugins_bad gstreamer
-    gst_ffmpeg gst_python
+    gst_ffmpeg
   ];
 in
 rec {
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
index 3babcb828337..f1afeb7f0d76 100644
--- a/pkgs/development/libraries/farstream/default.nix
+++ b/pkgs/development/libraries/farstream/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, libnice, pkgconfig, python, gstreamer, gst_plugins_base
-, pygobject, gst_python, gupnp_igd
+, pygobject, gupnp_igd
 , gst_plugins_good, gst_plugins_bad, gst_ffmpeg
 }:
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   buildNativeInputs = [ pkgconfig ];
 
-  propagatedBuildInputs = [ gstreamer gst_plugins_base gst_python 
+  propagatedBuildInputs = [ gstreamer gst_plugins_base
     gst_plugins_good gst_plugins_bad gst_ffmpeg
     ];
 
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
index e332c6b15b33..8932554b7991 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3782,7 +3782,7 @@ let
   mpfr = callPackage ../development/libraries/mpfr { };
 
   gst_all = {
-    inherit (pkgs) gstreamer gnonlin gst_python qt_gstreamer;
+    inherit (pkgs) gstreamer gnonlin qt_gstreamer;
     gstPluginsBase = pkgs.gst_plugins_base;
     gstPluginsBad = pkgs.gst_plugins_bad;
     gstPluginsGood = pkgs.gst_plugins_good;
@@ -3802,8 +3802,6 @@ let
 
   gst_ffmpeg = callPackage ../development/libraries/gstreamer/gst-ffmpeg {};
 
-  gst_python = callPackage ../development/libraries/gstreamer/gst-python {};
-
   gnonlin = callPackage ../development/libraries/gstreamer/gnonlin {};
 
   qt_gstreamer = callPackage ../development/libraries/gstreamer/qt-gstreamer {};
@@ -8780,7 +8778,7 @@ let
   gajim = builderDefsPackage (import ../applications/networking/instant-messengers/gajim) {
     inherit perl intltool pyGtkGlade gettext pkgconfig makeWrapper pygobject
       pyopenssl gtkspell libsexy pycrypto aspell pythonDBus pythonSexy
-      docutils gtk farstream gst_plugins_bad gstreamer gst_ffmpeg gst_python;
+      docutils gtk farstream gst_plugins_bad gstreamer gst_ffmpeg;
     dbus = dbus.libs;
     inherit (gnome) libglade;
     inherit (xlibs) libXScrnSaver libXt xproto libXext xextproto libX11
