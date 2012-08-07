From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] gst-ffmpeg: Rename to gst-libav.
Date: Tue, 07 Aug 2012 10:32:36 +0000
Message-ID: <90.patch.7f37d6df6d50@nixpkgs.nixlore.dev>
In-Reply-To: <90@nixpkgs.nixlore.dev>
References: <90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90/commits/7f37d6df6d5093310572faae7e469d4660cc068d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename gst-ffmpeg to gst-libav and update all references pointing to gst-ffmpeg,
as noted by @vcunat. For more info please look at the release notes of 0.11.90:

http://gstreamer.freedesktop.org/releases/gst-libav/0.11.90.html
Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../networking/browsers/uzbl/default.nix      |  2 +-
 pkgs/applications/video/gnash/default.nix     |  8 ++---
 .../gstreamer/gst-ffmpeg/default.nix          | 31 -------------------
 .../libraries/gstreamer/gst-libav/default.nix | 31 +++++++++++++++++++
 pkgs/development/libraries/webkit/default.nix |  4 +--
 pkgs/development/libraries/webkit/gtk2.nix    |  4 +--
 pkgs/development/libraries/webkit/svn.nix     |  4 +--
 pkgs/top-level/all-packages.nix               | 10 +++---
 8 files changed, 47 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/gst-libav/default.nix

diff --git a/pkgs/applications/networking/browsers/uzbl/default.nix b/pkgs/applications/networking/browsers/uzbl/default.nix
index b85ad0e085eb..796d67bbfa24 100644
--- a/pkgs/applications/networking/browsers/uzbl/default.nix
+++ b/pkgs/applications/networking/browsers/uzbl/default.nix
@@ -31,7 +31,7 @@ rec {
       --prefix GST_PLUGIN_PATH : ${a.webkit.gstreamer}/lib/gstreamer-* \
       --prefix GST_PLUGIN_PATH : ${a.webkit.gst_plugins_base}/lib/gstreamer-* \
       --prefix GST_PLUGIN_PATH : ${a.webkit.gst_plugins_good}/lib/gstreamer-* \
-      --prefix GST_PLUGIN_PATH : ${a.webkit.gst_ffmpeg}/lib/gstreamer-* \
+      --prefix GST_PLUGIN_PATH : ${a.webkit.gst_libav}/lib/gstreamer-* \
       --prefix GIO_EXTRA_MODULES : ${a.glib_networking}/lib/gio/modules
     '';
 
diff --git a/pkgs/applications/video/gnash/default.nix b/pkgs/applications/video/gnash/default.nix
index db6bde782b99..9a7f97da3aea 100644
--- a/pkgs/applications/video/gnash/default.nix
+++ b/pkgs/applications/video/gnash/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl
 , SDL, SDL_mixer, gstreamer, gst_plugins_base, gst_plugins_good
-, gst_ffmpeg, speex
+, gst_libav, speex
 , libogg, libxml2, libjpeg, mesa, libpng, libungif, libtool
 , boost, freetype, agg, dbus, curl, pkgconfig, gettext
 , glib, gtk, gtkglext, x11, ming, dejagnu, python, perl
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   # XXX: KDE is supported as well so we could make it available optionally.
   buildInputs = [
     gettext x11 SDL SDL_mixer gstreamer gst_plugins_base gst_plugins_good
-    gst_ffmpeg speex libtool
+    gst_libav speex libtool
     libogg libxml2 libjpeg mesa libpng libungif boost freetype agg
     dbus curl pkgconfig glib gtk gtkglext
     xulrunner
@@ -84,12 +84,12 @@ stdenv.mkDerivation rec {
     make install-plugins
 
     # Wrap programs so the find the GStreamer plug-ins they need
-    # (e.g., gst-ffmpeg is needed to watch movies such as YouTube's).
+    # (e.g., gst-libav is needed to watch movies such as YouTube's).
     for prog in "$out/bin/"*
     do
       wrapProgram "$prog" --prefix                                            \
         GST_PLUGIN_PATH ":"                                                     \
-        "${gst_plugins_base}/lib/gstreamer-0.10:${gst_plugins_good}/lib/gstreamer-0.10:${gst_ffmpeg}/lib/gstreamer-0.10"
+        "${gst_plugins_base}/lib/gstreamer-0.10:${gst_plugins_good}/lib/gstreamer-0.10:${gst_libav}/lib/gstreamer-0.10"
     done
   '';
 
diff --git a/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix b/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
deleted file mode 100644
index 00f0180ae091..000000000000
--- a/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ fetchgit, stdenv, autoconf, automake, libtool, pkgconfig
-, gst_plugins_base, bzip2, yasm
-, useInternalLibAV ? false, libav ? null }:
-
-stdenv.mkDerivation rec {
-  name = "gst-ffmpeg-${version}";
-  version = "0.11.92";
-
-  src = fetchgit {
-    url = "git://anongit.freedesktop.org/gstreamer/gst-ffmpeg";
-    rev = "refs/tags/RELEASE-${version}";
-    sha256 = "cd0fb825bfceaea64581272e3db812595a7ee1644281bdc466dc1ecc9c46f8b6";
-  };
-
-  preConfigure = "autoreconf -vfi";
-
-  # Upstream strongly recommends against using --with-system-ffmpeg,
-  # but we do it anyway because we're so hardcore (and we don't want
-  # multiple copies of ffmpeg).
-  configureFlags = stdenv.lib.optionalString (!useInternalLibAV) "--with-system-libav";
-
-  buildInputs =
-    [ autoconf automake libtool pkgconfig bzip2 gst_plugins_base ]
-    ++ (if useInternalLibAV then [ yasm ] else [ libav ]);
-
-  meta = {
-    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
-    description = "GStreamer's plug-in using FFmpeg";
-    license = "GPLv2+";
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/gst-libav/default.nix b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
new file mode 100644
index 000000000000..c08cb489b221
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
@@ -0,0 +1,31 @@
+{ fetchgit, stdenv, autoconf, automake, libtool, pkgconfig
+, gst_plugins_base, bzip2, yasm
+, useInternalLibAV ? false, libav ? null }:
+
+stdenv.mkDerivation rec {
+  name = "gst-libav-${version}";
+  version = "0.11.92";
+
+  src = fetchgit {
+    url = "git://anongit.freedesktop.org/gstreamer/gst-ffmpeg";
+    rev = "refs/tags/RELEASE-${version}";
+    sha256 = "cd0fb825bfceaea64581272e3db812595a7ee1644281bdc466dc1ecc9c46f8b6";
+  };
+
+  preConfigure = "autoreconf -vfi";
+
+  # Upstream strongly recommends against using --with-system-libav,
+  # but we do it anyway because we're so hardcore (and we don't want
+  # multiple copies of libav).
+  configureFlags = stdenv.lib.optionalString (!useInternalLibAV) "--with-system-libav";
+
+  buildInputs =
+    [ autoconf automake libtool pkgconfig bzip2 gst_plugins_base ]
+    ++ (if useInternalLibAV then [ yasm ] else [ libav ]);
+
+  meta = {
+    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
+    description = "GStreamer's plug-in using LibAV";
+    license = "GPLv2+";
+  };
+}
diff --git a/pkgs/development/libraries/webkit/default.nix b/pkgs/development/libraries/webkit/default.nix
index c0fd878e0bb5..7b71bcae1da1 100644
--- a/pkgs/development/libraries/webkit/default.nix
+++ b/pkgs/development/libraries/webkit/default.nix
@@ -18,7 +18,7 @@ rec {
     ];
 
   propagatedBuildInputs = [
-    gstreamer gst_plugins_base gst_ffmpeg gst_plugins_good
+    gstreamer gst_plugins_base gst_libav gst_plugins_good
     ];
 
   configureFlags = [
@@ -84,6 +84,6 @@ rec {
     maintainers = [stdenv.lib.maintainers.raskin];
   };
   passthru = {
-    inherit gstreamer gst_plugins_base gst_plugins_good gst_ffmpeg;
+    inherit gstreamer gst_plugins_base gst_plugins_good gst_libav;
   };
 }
diff --git a/pkgs/development/libraries/webkit/gtk2.nix b/pkgs/development/libraries/webkit/gtk2.nix
index 5c755c193a52..697b82d2c7ac 100644
--- a/pkgs/development/libraries/webkit/gtk2.nix
+++ b/pkgs/development/libraries/webkit/gtk2.nix
@@ -18,7 +18,7 @@ rec {
     ];
 
   propagatedBuildInputs = [
-    gstreamer gst_plugins_base gst_ffmpeg gst_plugins_good
+    gstreamer gst_plugins_base gst_libav gst_plugins_good
     ];
 
   configureFlags = [
@@ -86,6 +86,6 @@ rec {
     maintainers = [stdenv.lib.maintainers.raskin];
   };
   passthru = {
-    inherit gstreamer gst_plugins_base gst_plugins_good gst_ffmpeg;
+    inherit gstreamer gst_plugins_base gst_plugins_good gst_libav;
   };
 }
diff --git a/pkgs/development/libraries/webkit/svn.nix b/pkgs/development/libraries/webkit/svn.nix
index db6fe1ba55c8..8cbcee741b67 100644
--- a/pkgs/development/libraries/webkit/svn.nix
+++ b/pkgs/development/libraries/webkit/svn.nix
@@ -17,7 +17,7 @@ rec {
     ];
 
   propagatedBuildInputs = [
-    gstreamer gst_plugins_base gst_ffmpeg gst_plugins_good
+    gstreamer gst_plugins_base gst_libav gst_plugins_good
     ];
 
   configureCommand = "./autogen.sh ";
@@ -86,6 +86,6 @@ rec {
     maintainers = [stdenv.lib.maintainers.raskin];
   };
   passthru = {
-    inherit gstreamer gst_plugins_base gst_plugins_good gst_ffmpeg;
+    inherit gstreamer gst_plugins_base gst_plugins_good gst_libav;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15bc45dbdacf..80dade40ac54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3749,7 +3749,7 @@ let
     gstPluginsBad = pkgs.gst_plugins_bad;
     gstPluginsGood = pkgs.gst_plugins_good;
     gstPluginsUgly = pkgs.gst_plugins_ugly;
-    gstFfmpeg = pkgs.gst_ffmpeg;
+    gstLibAV = pkgs.gst_libav;
   };
 
   gstreamer = callPackage ../development/libraries/gstreamer/gstreamer {};
@@ -3762,7 +3762,7 @@ let
 
   gst_plugins_ugly = callPackage ../development/libraries/gstreamer/gst-plugins-ugly {};
 
-  gst_ffmpeg = callPackage ../development/libraries/gstreamer/gst-ffmpeg {};
+  gst_libav = callPackage ../development/libraries/gstreamer/gst-libav {};
 
   gnonlin = callPackage ../development/libraries/gstreamer/gnonlin {};
 
@@ -4935,7 +4935,7 @@ let
         icu cairo intltool automake libtool
         pkgconfig autoconf bison libproxy enchant
         python ruby which flex geoclue;
-      inherit gstreamer gst_plugins_base gst_ffmpeg
+      inherit gstreamer gst_plugins_base gst_libav
         gst_plugins_good;
       inherit (xlibs) libXt renderproto libXrender kbproto;
       libpng = libpng12;
@@ -4951,7 +4951,7 @@ let
         icu cairo intltool automake libtool
         pkgconfig autoconf bison libproxy enchant
         python ruby which flex geoclue;
-      inherit gstreamer gst_plugins_base gst_ffmpeg
+      inherit gstreamer gst_plugins_base gst_libav
         gst_plugins_good;
       inherit (xlibs) libXt renderproto libXrender;
       libpng = libpng12;
@@ -4967,7 +4967,7 @@ let
         icu cairo perl intltool automake libtool
         pkgconfig autoconf bison libproxy enchant
         python ruby which flex geoclue;
-      inherit gstreamer gst_plugins_base gst_ffmpeg
+      inherit gstreamer gst_plugins_base gst_libav
         gst_plugins_good;
       inherit (xlibs) libXt renderproto libXrender;
       libpng = libpng12;
