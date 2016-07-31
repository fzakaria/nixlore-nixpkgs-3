From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gstreamer: remove top-level aliases
Date: Sun, 31 Jul 2016 14:47:20 +0000
Message-ID: <17401.patch.a8f10b5d2dc9@nixpkgs.nixlore.dev>
In-Reply-To: <17401@nixpkgs.nixlore.dev>
References: <17401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17401/commits/a8f10b5d2dc98e7db3f7e8b2a9ae4cdb04134878
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure all packages depend on gst_all instead
---
 pkgs/applications/audio/banshee/default.nix       |  8 ++++----
 pkgs/applications/audio/clementine/default.nix    |  4 ++--
 pkgs/applications/audio/morituri/default.nix      |  6 +++---
 pkgs/applications/audio/quodlibet/default.nix     | 15 +++++----------
 pkgs/applications/misc/workrave/default.nix       |  4 ++--
 pkgs/applications/misc/xneur/0.8.nix              |  4 ++--
 pkgs/applications/misc/xneur/default.nix          |  4 ++--
 .../networking/browsers/firefox-bin/default.nix   |  7 +++----
 .../networking/browsers/firefox/default.nix       |  5 +++--
 .../networking/browsers/opera/default.nix         |  8 ++++----
 .../networking/browsers/vivaldi/default.nix       |  4 ++--
 .../instant-messengers/baresip/default.nix        |  6 +++---
 .../instant-messengers/pidgin/default.nix         |  4 ++--
 .../instant-messengers/zoom-us/default.nix        |  7 +++----
 .../mailreaders/thunderbird-bin/default.nix       |  7 +++----
 .../mailreaders/thunderbird/default.nix           |  2 +-
 pkgs/applications/video/gnash/default.nix         |  7 +++----
 pkgs/applications/video/miro/default.nix          |  5 ++---
 pkgs/desktops/enlightenment/evas.nix              |  4 ++--
 .../gnome-3/3.20/core/gnome-shell/default.nix     |  4 ++--
 .../gnome-3/3.20/misc/pomodoro/default.nix        |  8 ++++----
 pkgs/desktops/xfce/applications/xfce4-mixer.nix   | 10 +++++-----
 pkgs/desktops/xfce/applications/xfce4-volumed.nix |  6 +++---
 .../interpreters/xulrunner/default.nix            |  4 ++--
 pkgs/development/libraries/despotify/default.nix  |  4 ++--
 pkgs/development/libraries/farsight2/default.nix  |  8 ++++----
 .../development/libraries/libcanberra/default.nix |  2 +-
 pkgs/development/libraries/wxGTK-2.8/default.nix  |  4 ++--
 pkgs/development/libraries/wxGTK-2.9/default.nix  |  4 ++--
 pkgs/development/libraries/wxGTK-3.0/default.nix  |  6 +++---
 pkgs/tools/networking/uget/default.nix            |  6 +++---
 pkgs/top-level/all-packages.nix                   | 11 ++---------
 32 files changed, 86 insertions(+), 102 deletions(-)

diff --git a/pkgs/applications/audio/banshee/default.nix b/pkgs/applications/audio/banshee/default.nix
index d1c0c2afa83b..cf74fd4d28ad 100644
--- a/pkgs/applications/audio/banshee/default.nix
+++ b/pkgs/applications/audio/banshee/default.nix
@@ -1,5 +1,4 @@
-{ pkgs, stdenv, lib, fetchurl, intltool, pkgconfig, gstreamer, gst-plugins-base
-, gst-plugins-good, gst-plugins-bad, gst-plugins-ugly, gst-ffmpeg, glib
+{ pkgs, stdenv, lib, fetchurl, intltool, pkgconfig, gst_all, glib
 , mono, mono-addins, dbus-sharp-1_0, dbus-sharp-glib-1_0, notify-sharp, gtk-sharp-2_0
 , boo, gdata-sharp, taglib-sharp, sqlite, gnome-sharp, gconf, gtk-sharp-beans, gio-sharp
 , libmtp, libgpod, mono-zeroconf }:
@@ -16,7 +15,7 @@ stdenv.mkDerivation rec {
   dontStrip = true;
 
   nativeBuildInputs = [ pkgconfig intltool ];
-  buildInputs = [
+  buildInputs = with gst_all; [
     gtk-sharp-2_0.gtk gstreamer gst-plugins-base gst-plugins-good
     gst-plugins-bad gst-plugins-ugly gst-ffmpeg
     mono dbus-sharp-1_0 dbus-sharp-glib-1_0 mono-addins notify-sharp
@@ -33,7 +32,8 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = let
-    ldLibraryPath = lib.makeLibraryPath [ gtk-sharp-2_0.gtk gtk-sharp-2_0 sqlite gconf glib gstreamer ];
+    ldLibraryPath = lib.makeLibraryPath [ gtk-sharp-2_0.gtk gtk-sharp-2_0
+    sqlite gconf glib gst_all.gstreamer ];
 
     monoGACPrefix = lib.concatStringsSep ":" [
       mono dbus-sharp-1_0 dbus-sharp-glib-1_0 mono-addins notify-sharp gtk-sharp-2_0
diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 01c8ecaced0d..87817c56816c 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, boost, cmake, gettext, gstreamer, gst-plugins-base
+{ stdenv, fetchurl, boost, cmake, gettext, gst_all
 , liblastfm, qt4, taglib, fftw, glew, qjson, sqlite, libgpod, libplist
 , usbmuxd, libmtp, gvfs, libcdio, libspotify, protobuf, qca2, pkgconfig
 , sparsehash, config, makeWrapper, runCommand, gst_plugins }:
@@ -21,7 +21,7 @@ let
     ./clementine-spotify-blob.patch
   ];
 
-  buildInputs = [
+  buildInputs = with gst_all; [
     boost
     cmake
     fftw
diff --git a/pkgs/applications/audio/morituri/default.nix b/pkgs/applications/audio/morituri/default.nix
index 62224a47253b..f906d72ab90a 100644
--- a/pkgs/applications/audio/morituri/default.nix
+++ b/pkgs/applications/audio/morituri/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchgit, python, pythonPackages, cdparanoia, cdrdao
-, pygobject, gst-python, gst-plugins-base, gst-plugins-good
+, pygobject, gst_all
 , setuptools, utillinux, makeWrapper, substituteAll, autoreconfHook }:
 
 stdenv.mkDerivation rec {
@@ -15,13 +15,13 @@ stdenv.mkDerivation rec {
   };
 
   pythonPath = [
-    pygobject gst-python pythonPackages.musicbrainzngs
+    pygobject gst_all.gst-python pythonPackages.musicbrainzngs
     pythonPackages.pycdio pythonPackages.pyxdg setuptools
     pythonPackages.CDDB
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
+  buildInputs = with gst_all; [
     python cdparanoia cdrdao utillinux makeWrapper
     gst-plugins-base gst-plugins-good
   ] ++ pythonPath;
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 2eba1b9a2daa..78c15f917718 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -1,11 +1,6 @@
 { stdenv, fetchurl, python, buildPythonApplication, mutagen, pygtk, pygobject, intltool
-, pythonDBus, gst-python, withGstPlugins ? false, gst-plugins-base ? null
-, gst-plugins-good ? null, gst-plugins-ugly ? null, gst-plugins-bad ? null }:
-
-assert withGstPlugins -> gst-plugins-base != null
-                         || gst-plugins-good != null
-                         || gst-plugins-ugly != null
-                         || gst-plugins-bad != null;
+, pythonDBus, gst_all, withGstPlugins ? false
+}:
 
 let version = "2.6.3"; in
 
@@ -43,12 +38,12 @@ buildPythonApplication {
 
   patches = [ ./quodlibet-package-plugins.patch ];
 
-  buildInputs = stdenv.lib.optionals withGstPlugins [
+  buildInputs = stdenv.lib.optionals withGstPlugins (with gst_all; [
     gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad
-  ];
+  ]);
 
   propagatedBuildInputs = [
-    mutagen pygtk pygobject pythonDBus gst-python intltool
+    mutagen pygtk pygobject pythonDBus gst_all.gst-python intltool
   ];
 
   postInstall = stdenv.lib.optionalString withGstPlugins ''
diff --git a/pkgs/applications/misc/workrave/default.nix b/pkgs/applications/misc/workrave/default.nix
index e9e34518932f..3dc10cec3b78 100644
--- a/pkgs/applications/misc/workrave/default.nix
+++ b/pkgs/applications/misc/workrave/default.nix
@@ -2,7 +2,7 @@
 , autoconf, automake, gettext, intltool, libtool, pkgconfig
 , libICE, libSM, libXScrnSaver, libXtst, cheetah
 , glib, glibmm, gtk, gtkmm, atk, pango, pangomm, cairo, cairomm
-, dbus, dbus_glib, GConf, gconfmm, gdome2, gstreamer, libsigcxx }:
+, dbus, dbus_glib, GConf, gconfmm, gdome2, gst_all, libsigcxx }:
 
 stdenv.mkDerivation rec {
   name = "workrave-${version}";
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libICE libSM libXScrnSaver libXtst cheetah
     glib glibmm gtk gtkmm atk pango pangomm cairo cairomm
-    dbus dbus_glib GConf gconfmm gdome2 gstreamer libsigcxx
+    dbus dbus_glib GConf gconfmm gdome2 gst_all.gstreamer libsigcxx
   ];
 
   preConfigure = "./autogen.sh";
diff --git a/pkgs/applications/misc/xneur/0.8.nix b/pkgs/applications/misc/xneur/0.8.nix
index 3eb84e6d4eae..cfc39b2f1f53 100644
--- a/pkgs/applications/misc/xneur/0.8.nix
+++ b/pkgs/applications/misc/xneur/0.8.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, pcre, gstreamer, glib, libxml2, aspell
+{ stdenv, fetchurl, pkgconfig, pcre, gst_all, glib, libxml2, aspell
 , imlib2, xorg, xosd }:
 
 stdenv.mkDerivation {
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   };
 
   buildInputs =
-    [ xorg.libX11 pkgconfig pcre gstreamer glib libxml2 aspell
+    [ xorg.libX11 pkgconfig pcre gst_all.gstreamer glib libxml2 aspell
       xorg.libXpm imlib2 xosd xorg.libXt xorg.libXext
     ];
 
diff --git a/pkgs/applications/misc/xneur/default.nix b/pkgs/applications/misc/xneur/default.nix
index 8e3165b75d26..4c75b67d0f76 100644
--- a/pkgs/applications/misc/xneur/default.nix
+++ b/pkgs/applications/misc/xneur/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, xorg, pcre, gstreamer, glib, libxml2
+{ stdenv, fetchurl, pkgconfig, xorg, pcre, gst_all, glib, libxml2
 , aspell, cairo, imlib2, xosd, libnotify, gtk, pango, atk, enchant,
  gdk_pixbuf}:
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs =
-    [ xorg.libX11 pkgconfig pcre gstreamer glib libxml2 aspell cairo
+    [ xorg.libX11 pkgconfig pcre gst_all.gstreamer glib libxml2 aspell cairo
       xorg.libXpm imlib2 xosd xorg.libXt xorg.libXext xorg.libXi libnotify
       gtk pango enchant gdk_pixbuf
     ];
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 27b3ec2f5427..66677037812f 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -11,8 +11,7 @@
 , gdk_pixbuf
 , glib
 , glibc
-, gst-plugins-base
-, gstreamer
+, gst_all
 , gtk2
 , gtk3
 , libX11
@@ -83,8 +82,8 @@ stdenv.mkDerivation {
       gdk_pixbuf
       glib
       glibc
-      gst-plugins-base
-      gstreamer
+      gst_all.gst-plugins-base
+      gst_all.gstreamer
       gtk2
       gtk3
       libX11
diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index 97bf9d6ca0af..63a3e8d06d39 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -3,7 +3,7 @@
 , freetype, fontconfig, file, alsaLib, nspr, nss, libnotify
 , yasm, mesa, sqlite, unzip, makeWrapper, pysqlite
 , hunspell, libevent, libstartup_notification, libvpx
-, cairo, gstreamer, gst-plugins-base, icu, libpng, jemalloc, libpulseaudio
+, cairo, gst_all, icu, libpng, jemalloc, libpulseaudio
 , autoconf213, which
 , enableGTK3 ? false
 , debugBuild ? false
@@ -41,7 +41,8 @@ common = { pname, version, sha512 }: stdenv.mkDerivation rec {
       libpulseaudio # only headers are needed
     ]
     ++ lib.optional enableGTK3 gtk3
-    ++ lib.optionals (!passthru.ffmpegSupport) [ gstreamer gst-plugins-base ];
+    ++ lib.optionals (!passthru.ffmpegSupport) (with gst_all; [ gstreamer
+    gst-plugins-base ]);
 
   nativeBuildInputs = [autoconf213 which];
 
diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index db4cf0402f7d..05e866e134be 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, zlib, libX11, libXext, libSM, libICE, libXt
 , freetype, fontconfig, libXft, libXrender, libxcb, expat, libXau, libXdmcp
 , libuuid, cups, xz
-, gstreamer, gst-plugins-base, libxml2
+, gst_all, libxml2
 , gtkSupport ? true, glib, gtk, pango, gdk_pixbuf, cairo, atk
 , kdeSupport ? false, qt4, kdelibs
 }:
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
     '';
 
   buildInputs =
-    [ stdenv.cc.cc stdenv.cc.libc zlib libX11 libXt libXext libSM libICE
-      libXft freetype fontconfig libXrender libuuid expat
-      gstreamer libxml2 gst-plugins-base
+    with gst_all; [ stdenv.cc.cc stdenv.cc.libc zlib libX11 libXt libXext libSM libICE
+      libXft freetype fontconfig libXrender libuuid expat libxml2
+      gstreamer gst-plugins-base
     ]
     ++ stdenv.lib.optionals gtkSupport [ glib gtk pango gdk_pixbuf cairo atk ]
     ++ stdenv.lib.optionals kdeSupport [ kdelibs qt4 ];
diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 0a6a5ccf4ba7..e52fcc334ecd 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -3,7 +3,7 @@
 , alsaLib, dbus_libs, cups, libexif, ffmpeg, libudev
 , freetype, fontconfig, libXft, libXrender, libxcb, expat, libXau, libXdmcp
 , libuuid, xz
-, gstreamer, gst-plugins-base, libxml2
+, gst_all, libxml2
 , glib, gtk, pango, gdk_pixbuf, cairo, atk, gnome3
 , nss, nspr
 , patchelf
@@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
     tar -xvf data.tar.xz
   '';
 
-  buildInputs =
+  buildInputs = with gst_all;
     [ stdenv.cc.cc stdenv.cc.libc zlib libX11 libXt libXext libSM libICE
       libXi libXft libXcursor libXfixes libXScrnSaver libXcomposite libXdamage libXtst libXrandr
       atk alsaLib dbus_libs cups gtk gdk_pixbuf libexif ffmpeg libudev
diff --git a/pkgs/applications/networking/instant-messengers/baresip/default.nix b/pkgs/applications/networking/instant-messengers/baresip/default.nix
index a59a24f1996a..293debd1e9b8 100644
--- a/pkgs/applications/networking/instant-messengers/baresip/default.nix
+++ b/pkgs/applications/networking/instant-messengers/baresip/default.nix
@@ -1,6 +1,6 @@
 {stdenv, fetchurl, zlib, openssl, libre, librem, pkgconfig
-, cairo, mpg123, gstreamer, gst-ffmpeg, gst-plugins-base, gst-plugins-bad
-, gst-plugins-good, alsaLib, SDL, libv4l, celt, libsndfile, srtp, ffmpeg
+, cairo, mpg123, gst_all
+, alsaLib, SDL, libv4l, celt, libsndfile, srtp, ffmpeg
 , gsm, speex, portaudio, spandsp, libuuid
 }:
 stdenv.mkDerivation rec {
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     url = "http://www.creytiv.com/pub/baresip-${version}.tar.gz";
     sha256 = "1ldh3sc4n19vsjfc1f3kbrin7djb1z6y1rkisc5f6zjx4bd6535v";
   };
-  buildInputs = [zlib openssl libre librem pkgconfig
+  buildInputs = with gst_all; [ zlib openssl libre librem pkgconfig
     cairo mpg123 gstreamer gst-ffmpeg gst-plugins-base gst-plugins-bad gst-plugins-good
     alsaLib SDL libv4l celt libsndfile srtp ffmpeg gsm speex portaudio spandsp libuuid
     ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index 57009a44ccde..f8179f4631b4 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, makeWrapper, pkgconfig, gtk, gtkspell, aspell
-, gstreamer, gst-plugins-base, gst-plugins-good, startupnotification, gettext
+, gst_all, startupnotification, gettext
 , perl, perlXMLParser, libxml2, nss, nspr, farsight2
 , libXScrnSaver, ncurses, avahi, dbus, dbus_glib, intltool, libidn
 , lib, python, libICE, libXext, libSM
@@ -25,7 +25,7 @@ let unwrapped = stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [
+  buildInputs = with gst_all; [
     gtkspell aspell
     gstreamer gst-plugins-base gst-plugins-good startupnotification
     libxml2 nss nspr farsight2
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index f06669f48a56..d65195eed53d 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -2,8 +2,7 @@
 , fetchurl
 , gcc
 , glib
-, gst-plugins-base
-, gstreamer
+, gst_all
 , icu_54_1
 , libpulseaudio
 , libuuid
@@ -39,8 +38,8 @@ stdenv.mkDerivation rec {
       alsaLib
       gcc.cc
       glib
-      gst-plugins-base
-      gstreamer
+      gst_all.gst-plugins-base
+      gst_all.gstreamer
       icu_54_1
       libpulseaudio
       libuuid
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index ecc926b9a7ef..764e28ca79fb 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -13,8 +13,7 @@
 , gdk_pixbuf
 , glib
 , glibc
-, gst-plugins-base
-, gstreamer
+, gst_all
 , gtk
 , kerberos
 , libX11
@@ -85,8 +84,8 @@ stdenv.mkDerivation {
       gdk_pixbuf
       glib
       glibc
-      gst-plugins-base
-      gstreamer
+      gst_all.gst-plugins-base
+      gst_all.gstreamer
       gtk
       kerberos
       libX11
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 9d7e4dea8946..7e4b3ca9bd1f 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -3,7 +3,7 @@
 , freetype, fontconfig, file, alsaLib, nspr, nss, libnotify
 , yasm, mesa, sqlite, unzip, makeWrapper, pysqlite
 , hunspell, libevent, libstartup_notification, libvpx
-, cairo, gstreamer, gst-plugins-base, icu
+, cairo, icu
 , debugBuild ? false
 , # If you want the resulting program to call itself "Thunderbird"
   # instead of "Earlybird", enable this option.  However, those
diff --git a/pkgs/applications/video/gnash/default.nix b/pkgs/applications/video/gnash/default.nix
index 07cd03a64f39..5b29cbe24b51 100644
--- a/pkgs/applications/video/gnash/default.nix
+++ b/pkgs/applications/video/gnash/default.nix
@@ -1,6 +1,5 @@
 { stdenv, fetchurl, fetchpatch
-, SDL, SDL_mixer, gstreamer, gst-plugins-base, gst-plugins-good
-, gst-ffmpeg, speex
+, SDL, SDL_mixer, gst_all, speex
 , libogg, libxml2, libjpeg, mesa, libpng, libungif, libtool
 , boost, freetype, agg, dbus, curl, pkgconfig, gettext
 , glib, gtk, gtkglext, pangox_compat, xlibsWrapper, ming, dejagnu, python, perl
@@ -50,7 +49,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   # XXX: KDE is supported as well so we could make it available optionally.
-  buildInputs = [
+  buildInputs = with gst_all; [
     gettext xlibsWrapper SDL SDL_mixer gstreamer gst-plugins-base gst-plugins-good
     gst-ffmpeg speex libtool
     libogg libxml2 libjpeg mesa libpng libungif boost freetype agg
@@ -74,7 +73,7 @@ stdenv.mkDerivation rec {
        # In `libmedia', Gnash compiles with "-I$gst-plugins-base/include",
        # whereas it really needs "-I$gst-plugins-base/include/gstreamer-0.10".
        # Work around this using GCC's $CPATH variable.
-       export CPATH="${gst-plugins-base}/include/gstreamer-0.10:${gst-plugins-good}/include/gstreamer-0.10"
+       export CPATH="${gst_all.gst-plugins-base}/include/gstreamer-0.10:${gst_all.gst-plugins-good}/include/gstreamer-0.10"
        echo "\$CPATH set to \`$CPATH'"
 
        echo "\$GST_PLUGIN_PATH set to \`$GST_PLUGIN_PATH'"
diff --git a/pkgs/applications/video/miro/default.nix b/pkgs/applications/video/miro/default.nix
index b695567e90be..280ec579529e 100644
--- a/pkgs/applications/video/miro/default.nix
+++ b/pkgs/applications/video/miro/default.nix
@@ -1,8 +1,7 @@
 { stdenv, fetchurl, python, buildPythonApplication, pythonPackages, pkgconfig
 , pyrex096, ffmpeg, boost, glib, pygobject, gtk2, webkitgtk2, libsoup, pygtk
 , taglib, sqlite, pycurl, mutagen, pycairo, pythonDBus, pywebkitgtk
-, libtorrentRasterbar, glib_networking, gsettings_desktop_schemas
-, gst-python, gst-plugins-base, gst-plugins-good, gst-ffmpeg
+, libtorrentRasterbar, glib_networking, gsettings_desktop_schemas, gst_all
 , enableBonjour ? false, avahi ? null
 }:
 
@@ -73,7 +72,7 @@ buildPythonApplication rec {
     pygtk taglib gsettings_desktop_schemas sqlite
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with gst_all; [
     pygobject pygtk pycurl python.modules.sqlite3 mutagen pycairo pythonDBus
     pywebkitgtk libtorrentRasterbar
     gst-python gst-plugins-base gst-plugins-good gst-ffmpeg
diff --git a/pkgs/desktops/enlightenment/evas.nix b/pkgs/desktops/enlightenment/evas.nix
index cdc0df8fc1f0..ac7f08a73e55 100644
--- a/pkgs/desktops/enlightenment/evas.nix
+++ b/pkgs/desktops/enlightenment/evas.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, efl, zlib, libspectre, gstreamer, gst-plugins-base, gst-ffmpeg, gst-plugins-good, poppler, librsvg, libraw }:
+{ stdenv, fetchurl, pkgconfig, efl, zlib, libspectre, gst_all, poppler, librsvg, libraw }:
 stdenv.mkDerivation rec {
   name = "evas_generic_loaders-${version}";
   version = "1.17.0";
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
     url = "http://download.enlightenment.org/rel/libs/evas_generic_loaders/${name}.tar.xz";
     sha256 = "0ynq1nx0bfgg19p4vki1fap36yyip53zaxpzncx2slr6jcx1kxf2";
   };
-  buildInputs = [ pkgconfig efl zlib libspectre gstreamer gst-plugins-base gst-ffmpeg gst-plugins-good poppler librsvg libraw ];
+  buildInputs = with gst_all; [ pkgconfig efl zlib libspectre gstreamer gst-plugins-base gst-ffmpeg gst-plugins-good poppler librsvg libraw ];
   meta = {
     description = "Extra image decoders";
     homepage = http://enlightenment.org/;
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-shell/default.nix
index d0d7bceef61f..604ce60d7645 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-shell/default.nix
@@ -2,7 +2,7 @@
 , python3Packages, libsoup, polkit, clutter, networkmanager, docbook_xsl , docbook_xsl_ns, at_spi2_core
 , libstartup_notification, telepathy_glib, telepathy_logger, libXtst, p11_kit, unzip
 , sqlite, libgweather, libcanberra_gtk3
-, libpulseaudio, libical, libtool, nss, gobjectIntrospection, gstreamer, makeWrapper
+, libpulseaudio, libical, libtool, nss, gobjectIntrospection, gst_all, makeWrapper
 , accountsservice, gdk_pixbuf, gdm, upower, ibus, networkmanagerapplet, librsvg }:
 
 # http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/gnome-base/gnome-shell/gnome-shell-3.10.2.1.ebuild?revision=1.3&view=markup
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
       libcroco intltool libsecret pkgconfig libsoup polkit libcanberra gdk_pixbuf librsvg
       clutter networkmanager libstartup_notification telepathy_glib docbook_xsl docbook_xsl_ns
       libXtst p11_kit networkmanagerapplet gjs mutter libpulseaudio caribou evolution_data_server
-      libical libtool nss gtk gstreamer makeWrapper gdm
+      libical libtool nss gtk gst_all.gstreamer makeWrapper gdm
       libcanberra_gtk3 gnome_control_center
       defaultIconTheme sqlite gnome3.gnome-bluetooth
       libgweather # not declared at build time, but typelib is needed at runtime
diff --git a/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix b/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix
index 8e90c93d0cec..39d63da72918 100644
--- a/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, which, automake113x, intltool, pkgconfig, libtool, makeWrapper,
-  dbus_glib, libcanberra, gst_all_1, vala, gnome3, gtk3, gst-plugins-base,
+  dbus_glib, libcanberra, gst_all_1, vala, gnome3, gtk3,
   glib, gobjectIntrospection, telepathy_glib
 }:
 
@@ -16,10 +16,10 @@ stdenv.mkDerivation rec {
 
   configureScript = ''./autogen.sh'';
 
-  buildInputs = [
+  buildInputs = with gst_all_1; [
     which automake113x intltool glib gobjectIntrospection pkgconfig libtool
-    makeWrapper dbus_glib libcanberra vala gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
+    makeWrapper dbus_glib libcanberra vala
+    gstreamer gst-plugins-base gst-plugins-good
     gnome3.gsettings_desktop_schemas gnome3.gnome_desktop
     gnome3.gnome_common gnome3.gnome_shell gtk3 telepathy_glib
     gnome3.defaultIconTheme
diff --git a/pkgs/desktops/xfce/applications/xfce4-mixer.nix b/pkgs/desktops/xfce/applications/xfce4-mixer.nix
index 8d73ea232c9d..cc025c2760ea 100644
--- a/pkgs/desktops/xfce/applications/xfce4-mixer.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-mixer.nix
@@ -1,16 +1,16 @@
 { stdenv, fetchurl, pkgconfig, intltool, makeWrapper
-, glib, gstreamer, gst-plugins-base, gtk
+, glib, gst_all, gtk
 , libxfce4util, libxfce4ui, xfce4panel, xfconf, libunique ? null
-, pulseaudioSupport ? false, gst-plugins-good
+, pulseaudioSupport ? false
 }:
 
 let
   # The usual Gstreamer plugins package has a zillion dependencies
   # that we don't need for a simple mixer, so build a minimal package.
-  gst-plugins-minimal = gst-plugins-base.override {
+  gst-plugins-minimal = gst_all.gst-plugins-base.override {
     minimalDeps = true;
   };
-  gst-plugins-pulse = gst-plugins-good.override {
+  gst-plugins-pulse = gst_all.gst-plugins-good.override {
     minimalDeps = true;
   };
   gst_plugins = [ gst-plugins-minimal ] ++ stdenv.lib.optional pulseaudioSupport gst-plugins-pulse;
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   name = "${p_name}-${ver_maj}.${ver_min}";
 
   buildInputs =
-    [ pkgconfig intltool glib gstreamer gtk
+    [ pkgconfig intltool glib gst_all.gstreamer gtk
       libxfce4util libxfce4ui xfce4panel xfconf libunique makeWrapper
     ] ++ gst_plugins;
 
diff --git a/pkgs/desktops/xfce/applications/xfce4-volumed.nix b/pkgs/desktops/xfce/applications/xfce4-volumed.nix
index b76b9d7765e0..49f13f736c6e 100644
--- a/pkgs/desktops/xfce/applications/xfce4-volumed.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-volumed.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, pkgconfig, makeWrapper
-, gstreamer, gtk2, gst-plugins-base, libnotify
+, gst_all, gtk2, libnotify
 , keybinder, xfconf
 }:
 
 let
   # The usual Gstreamer plugins package has a zillion dependencies
   # that we don't need for a simple mixer, so build a minimal package.
-  gst-plugins-minimal = gst-plugins-base.override {
+  gst-plugins-minimal = gst_all.gst-plugins-base.override {
     minimalDeps = true;
   };
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   name = "${p_name}-${ver_maj}.${ver_min}";
 
   buildInputs =
-    [ gstreamer gst-plugins-minimal gtk2
+    [ gst_all.gstreamer gst-plugins-minimal gtk2
       keybinder xfconf libnotify
     ];
 
diff --git a/pkgs/development/interpreters/xulrunner/default.nix b/pkgs/development/interpreters/xulrunner/default.nix
index eeccff53a623..43ce01362639 100644
--- a/pkgs/development/interpreters/xulrunner/default.nix
+++ b/pkgs/development/interpreters/xulrunner/default.nix
@@ -3,7 +3,7 @@
 , freetype, fontconfig, file, alsaLib, nspr, nss, libnotify
 , yasm, mesa, sqlite, unzip, makeWrapper, pysqlite
 , hunspell, libevent, libstartup_notification, libvpx
-, cairo, gstreamer, gst-plugins-base, icu, firefox-unwrapped
+, cairo, gst_all, icu, firefox-unwrapped
 , debugBuild ? false
 }:
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = firefox-unwrapped.src;
 
-  buildInputs =
+  buildInputs = with gst_all;
     [ pkgconfig gtk perl zip libIDL libjpeg zlib bzip2
       python dbus dbus_glib pango freetype fontconfig xorg.libXi
       xorg.libX11 xorg.libXrender xorg.libXft xorg.libXt file
diff --git a/pkgs/development/libraries/despotify/default.nix b/pkgs/development/libraries/despotify/default.nix
index e774a9e923be..46724ab28cc3 100644
--- a/pkgs/development/libraries/despotify/default.nix
+++ b/pkgs/development/libraries/despotify/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv, fetchsvn, openssl, zlib, libvorbis, libpulseaudio, gstreamer, libao,
+  stdenv, fetchsvn, openssl, zlib, libvorbis, libpulseaudio, gst_all, libao,
   libtool, ncurses, glibc
 }:
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    openssl zlib libvorbis libpulseaudio gstreamer libao libtool ncurses glibc
+    openssl zlib libvorbis libpulseaudio gst_all.gstreamer libao libtool ncurses glibc
   ];
 
   configurePhase = "cd src";
diff --git a/pkgs/development/libraries/farsight2/default.nix b/pkgs/development/libraries/farsight2/default.nix
index 77ddd575f8e6..380fbfe195ca 100644
--- a/pkgs/development/libraries/farsight2/default.nix
+++ b/pkgs/development/libraries/farsight2/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, libnice, pkgconfig, python, gstreamer, gst-plugins-base
-, pygobject, gst-python, gupnp_igd }:
+{ stdenv, fetchurl, libnice, pkgconfig, python, gst_all
+, pygobject, gupnp_igd }:
 
 stdenv.mkDerivation rec {
   name = "farsight2-0.0.31";
@@ -9,11 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "16qz4x14rdycm4nrn5wx6k2y22fzrazsbmihrxdwafx9cyf23kjm";
   };
 
-  buildInputs = [ libnice python pygobject gst-python gupnp_igd ];
+  buildInputs = [ libnice python pygobject gst_all.gst-python gupnp_igd ];
 
   nativeBuildInputs = [ pkgconfig ];
 
-  propagatedBuildInputs = [ gstreamer gst-plugins-base ];
+  propagatedBuildInputs = with gst_all; [ gstreamer gst-plugins-base ];
 
   meta = {
     homepage = http://farsight.freedesktop.org/wiki/;
diff --git a/pkgs/development/libraries/libcanberra/default.nix b/pkgs/development/libraries/libcanberra/default.nix
index 25be48026992..fd8127315f0e 100644
--- a/pkgs/development/libraries/libcanberra/default.nix
+++ b/pkgs/development/libraries/libcanberra/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, libtool, gtk ? null, libcap
-, alsaLib, libpulseaudio, gstreamer, gst-plugins-base, libvorbis }:
+, alsaLib, libpulseaudio, gst_all, libvorbis }:
 
 stdenv.mkDerivation rec {
   name = "libcanberra-0.30";
diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
index 8234c11318a8..7896d5f58958 100644
--- a/pkgs/development/libraries/wxGTK-2.8/default.nix
+++ b/pkgs/development/libraries/wxGTK-2.8/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
-, gstreamer, gst-plugins-base, GConf, libX11, cairo
+, gst_all, GConf, libX11, cairo
 , withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
 }:
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "1l1w4i113csv3bd5r8ybyj0qpxdq83lj6jrc5p7cc10mkwyiagqz";
   };
 
-  buildInputs = [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer gst-plugins-base GConf libX11 cairo ]
+  buildInputs = with gst_all; [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer gst-plugins-base GConf libX11 cairo ]
     ++ optional withMesa mesa;
 
   nativeBuildInputs = [ pkgconfig ];
diff --git a/pkgs/development/libraries/wxGTK-2.9/default.nix b/pkgs/development/libraries/wxGTK-2.9/default.nix
index f3e415040e82..833ff838ef46 100644
--- a/pkgs/development/libraries/wxGTK-2.9/default.nix
+++ b/pkgs/development/libraries/wxGTK-2.9/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
-, gstreamer, gst-plugins-base, GConf, setfile
+, gst_all, GConf, setfile
 , withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
 }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     sha256 = "04jda4bns7cmp7xy68qz112yg0lribpc6xs5k9gilfqcyhshqlvc";
   };
 
-  buildInputs =
+  buildInputs = with gst_all;
     [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer
       gst-plugins-base GConf ]
     ++ optional withMesa mesa
diff --git a/pkgs/development/libraries/wxGTK-3.0/default.nix b/pkgs/development/libraries/wxGTK-3.0/default.nix
index 402489076fc2..16f53f30e2b5 100644
--- a/pkgs/development/libraries/wxGTK-3.0/default.nix
+++ b/pkgs/development/libraries/wxGTK-3.0/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, gtk, libXinerama, libSM, libXxf86vm, xf86vidmodeproto
-, gstreamer, gst-plugins-base, GConf, setfile
+, gst_all, GConf, setfile
 , withMesa ? true, mesa ? null, compat24 ? false, compat26 ? true, unicode ? true,
 }:
 
@@ -19,8 +19,8 @@ stdenv.mkDerivation {
   };
 
   buildInputs =
-    [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer
-      gst-plugins-base GConf ]
+    with gst_all; [ gtk libXinerama libSM libXxf86vm xf86vidmodeproto
+      gstreamer gst-plugins-base GConf ]
     ++ optional withMesa mesa
     ++ optional stdenv.isDarwin setfile;
 
diff --git a/pkgs/tools/networking/uget/default.nix b/pkgs/tools/networking/uget/default.nix
index b5119bc594b7..b960fb8952ba 100644
--- a/pkgs/tools/networking/uget/default.nix
+++ b/pkgs/tools/networking/uget/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, intltool, openssl, curl, libnotify, gstreamer,
-  gst-plugins-base, gst-plugins-good, gnome3, makeWrapper, aria2 ? null }:
+{ stdenv, fetchurl, pkgconfig, intltool, openssl, curl, libnotify
+, gst_all, gnome3, makeWrapper, aria2 ? null }:
 
 stdenv.mkDerivation rec {
   name = "uget-${version}";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig intltool makeWrapper ];
   
-  buildInputs = [
+  buildInputs = with gst_all; [
     openssl curl libnotify gstreamer gst-plugins-base gst-plugins-good
     gnome3.gtk gnome3.dconf
   ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ea574640344..1091e6a2a41f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1036,7 +1036,7 @@ in
 
   clementine = callPackage ../applications/audio/clementine {
     boost = boost155;
-    gst_plugins = [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-ffmpeg ];
+    gst_plugins = with gst_all; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-ffmpeg ];
   };
 
   clementineFree = self.clementine.free;
@@ -7411,13 +7411,7 @@ in
   );
   gst_all = gst_all_0;
 
-  inherit (gst_all)
-    gstreamer gstreamermm gnonlin
-    gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly
-    gst-ffmpeg
-    gst-python
-    qt-gstreamer
-    ;
+  inherit (gst_all) qt-gstreamer;
 
   qt-gstreamer1 = gst_all_1.qt-gstreamer;
 
@@ -14330,7 +14324,6 @@ in
   quodlibet-with-gst-plugins = callPackage ../applications/audio/quodlibet {
     inherit (pythonPackages) mutagen;
     withGstPlugins = true;
-    gst-plugins-bad = null;
   };
 
   qutebrowser = qt55.callPackage ../applications/networking/browsers/qutebrowser {
