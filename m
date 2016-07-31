From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gstreamer: restructure all the things
Date: Sun, 31 Jul 2016 14:47:18 +0000
Message-ID: <17401.patch.5d4dcd7f6d79@nixpkgs.nixlore.dev>
In-Reply-To: <17401@nixpkgs.nixlore.dev>
References: <17401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17401/commits/5d4dcd7f6d7923729def2f5a74deab7602ac1d55
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a top-level default.nix to both gstreamer package collections.

Move the current version into it's own sub-folder.

Other packages should always import gst_all and let the top-level select
the right version.

Make the python package an override instead.
---
 .../libraries/gstreamer/0.10/default.nix      | 41 +++++++++++++
 .../gstreamer/0.10/gnonlin/default.nix        | 21 +++++++
 .../gstreamer/0.10/gst-ffmpeg/default.nix     | 29 +++++++++
 .../0.10/gst-plugins-bad/default.nix          | 30 +++++++++
 .../0.10/gst-plugins-base/default.nix         | 52 ++++++++++++++++
 .../0.10/gst-plugins-base/gcc-4.9.patch       | 38 ++++++++++++
 .../0.10/gst-plugins-good/default.nix         | 52 ++++++++++++++++
 .../gst-plugins-good/linux-headers-3.9.patch  | 27 ++++++++
 .../gstreamer/0.10/gst-plugins-good/v4l.patch | 11 ++++
 .../0.10/gst-plugins-ugly/default.nix         | 32 ++++++++++
 .../gstreamer/0.10/gst-python/default.nix     | 33 ++++++++++
 .../0.10/gst-python/disable-testFake.patch    | 56 +++++++++++++++++
 .../gstreamer/0.10/gstreamer/darwin.patch     | 14 +++++
 .../gstreamer/0.10/gstreamer/default.nix      | 58 ++++++++++++++++++
 .../gstreamer/0.10/gstreamer/setup-hook.sh    |  8 +++
 .../gstreamer/0.10/gstreamermm/default.nix    | 31 ++++++++++
 .../0.10/qt-gstreamer/boost1.48.patch         | 49 +++++++++++++++
 .../gstreamer/0.10/qt-gstreamer/default.nix   | 20 ++++++
 .../libraries/gstreamer/1.8/default.nix       | 40 ++++++++++++
 .../gstreamer/1.8/gnonlin/default.nix         | 30 +++++++++
 .../1.8/gst-editing-services/default.nix      | 25 ++++++++
 .../gstreamer/1.8/gst-libav/default.nix       | 35 +++++++++++
 .../gstreamer/1.8/gst-plugins-bad/default.nix | 58 ++++++++++++++++++
 .../1.8/gst-plugins-base/default.nix          | 47 ++++++++++++++
 .../1.8/gst-plugins-good/default.nix          | 51 ++++++++++++++++
 .../1.8/gst-plugins-ugly/default.nix          | 39 ++++++++++++
 .../gstreamer/1.8/gst-python/default.nix      | 39 ++++++++++++
 .../different-path-with-pygobject.patch       | 20 ++++++
 .../gstreamer/1.8/gst-vaapi/default.nix       | 36 +++++++++++
 .../gstreamer/1.8/gst-validate/default.nix    | 34 +++++++++++
 .../gstreamer/1.8/gstreamer/default.nix       | 47 ++++++++++++++
 .../gstreamer/1.8/gstreamer/setup-hook.sh     |  9 +++
 .../gstreamer/1.8/gstreamermm/default.nix     | 31 ++++++++++
 .../gstreamer/1.8/qt-gstreamer/default.nix    | 31 ++++++++++
 .../libraries/gstreamer/bad/default.nix       | 58 ------------------
 .../libraries/gstreamer/base/default.nix      | 47 --------------
 .../libraries/gstreamer/core/default.nix      | 47 --------------
 .../libraries/gstreamer/core/setup-hook.sh    |  9 ---
 .../libraries/gstreamer/default.nix           | 33 ----------
 .../libraries/gstreamer/ges/default.nix       | 25 --------
 .../libraries/gstreamer/gnonlin/default.nix   | 30 ---------
 .../libraries/gstreamer/good/default.nix      | 51 ----------------
 .../gstreamer/gstreamermm/default.nix         | 31 ----------
 .../gstreamer/legacy/gnonlin/default.nix      | 21 -------
 .../gstreamer/legacy/gst-ffmpeg/default.nix   | 29 ---------
 .../legacy/gst-plugins-bad/default.nix        | 30 ---------
 .../legacy/gst-plugins-base/default.nix       | 52 ----------------
 .../legacy/gst-plugins-base/gcc-4.9.patch     | 38 ------------
 .../legacy/gst-plugins-good/default.nix       | 52 ----------------
 .../gst-plugins-good/linux-headers-3.9.patch  | 27 --------
 .../legacy/gst-plugins-good/v4l.patch         | 11 ----
 .../legacy/gst-plugins-ugly/default.nix       | 32 ----------
 .../gstreamer/legacy/gst-python/default.nix   | 33 ----------
 .../legacy/gst-python/disable-testFake.patch  | 56 -----------------
 .../gstreamer/legacy/gstreamer/darwin.patch   | 14 -----
 .../gstreamer/legacy/gstreamer/default.nix    | 58 ------------------
 .../gstreamer/legacy/gstreamer/setup-hook.sh  |  8 ---
 .../gstreamer/legacy/gstreamermm/default.nix  | 31 ----------
 .../legacy/qt-gstreamer/boost1.48.patch       | 49 ---------------
 .../gstreamer/legacy/qt-gstreamer/default.nix | 20 ------
 .../libraries/gstreamer/libav/default.nix     | 39 ------------
 .../libraries/gstreamer/python/default.nix    | 39 ------------
 .../different-path-with-pygobject.patch       | 20 ------
 .../gstreamer/qt-gstreamer/default.nix        | 31 ----------
 .../libraries/gstreamer/ugly/default.nix      | 39 ------------
 .../libraries/gstreamer/vaapi/default.nix     | 36 -----------
 .../libraries/gstreamer/validate/default.nix  | 34 -----------
 .../libraries/qt-4.x/4.8/default.nix          |  4 +-
 pkgs/top-level/all-packages.nix               | 61 +++++--------------
 pkgs/top-level/python-packages.nix            |  4 +-
 70 files changed, 1194 insertions(+), 1179 deletions(-)
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gnonlin/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-ffmpeg/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-bad/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/gcc-4.9.patch
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/linux-headers-3.9.patch
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/v4l.patch
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-plugins-ugly/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-python/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gst-python/disable-testFake.patch
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gstreamer/darwin.patch
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gstreamer/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gstreamer/setup-hook.sh
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/gstreamermm/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/boost1.48.patch
 create mode 100644 pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gnonlin/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-editing-services/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-libav/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-plugins-bad/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-plugins-base/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-plugins-good/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-plugins-ugly/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-python/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-python/different-path-with-pygobject.patch
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-vaapi/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gst-validate/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gstreamer/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gstreamer/setup-hook.sh
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/gstreamermm/default.nix
 create mode 100644 pkgs/development/libraries/gstreamer/1.8/qt-gstreamer/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/bad/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/base/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/core/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/core/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/gstreamer/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/ges/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/gnonlin/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/good/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/gstreamermm/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gnonlin/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-ffmpeg/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-bad/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/gcc-4.9.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/linux-headers-3.9.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/v4l.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-plugins-ugly/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-python/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gst-python/disable-testFake.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gstreamer/darwin.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/gstreamermm/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/boost1.48.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/libav/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/python/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/python/different-path-with-pygobject.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/ugly/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/vaapi/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/validate/default.nix

diff --git a/pkgs/development/libraries/gstreamer/0.10/default.nix b/pkgs/development/libraries/gstreamer/0.10/default.nix
new file mode 100644
index 000000000000..f9f5f1fa4869
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/default.nix
@@ -0,0 +1,41 @@
+{ pkgs, bison2, ffmpeg_0, boost155 }:
+let
+  callPackage = pkgs.newScope (pkgs // gst_all);
+  gst_all = rec {
+    gnonlin = callPackage ./gnonlin { };
+
+    gst-ffmpeg = callPackage ./gst-ffmpeg {
+      ffmpeg = ffmpeg_0;
+    };
+
+    gst-plugins-bad = callPackage ./gst-plugins-bad { };
+
+    gst-plugins-base = callPackage ./gst-plugins-base { };
+
+    gst-plugins-good = callPackage ./gst-plugins-good { };
+
+    gst-plugins-ugly = callPackage ./gst-plugins-ugly { };
+
+    gst-python = callPackage ./gst-python { };
+
+    gstreamer = callPackage ./gstreamer {
+      bison = bison2;
+    };
+
+    gstreamermm = callPackage ./gstreamermm { };
+
+    qt-gstreamer = callPackage ./qt-gstreamer {
+      boost = boost155;
+    };
+
+    # Legacy aliases
+    gst_ffmpeg = gst-ffmpeg;
+    gst_plugins_bad = gst-plugins-bad;
+    gst_plugins_base = gst-plugins-base;
+    gst_plugins_good = gst-plugins-good;
+    gst_plugins_ugly = gst-plugins-ugly;
+    gst_python = gst-python;
+    qt_gstreamer = qt-gstreamer;
+  };
+in
+  gst_all
diff --git a/pkgs/development/libraries/gstreamer/0.10/gnonlin/default.nix b/pkgs/development/libraries/gstreamer/0.10/gnonlin/default.nix
new file mode 100644
index 000000000000..777f4a06313b
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gnonlin/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, pkgconfig, gst_plugins_base, gstreamer }:
+
+stdenv.mkDerivation rec {
+  name = "gnonlin-0.10.17";
+
+  src = fetchurl {
+    urls = [
+      "http://gstreamer.freedesktop.org/src/gnonlin/${name}.tar.bz2"
+      "mirror://gentoo/distfiles/${name}.tar.bz2"
+      ];
+    sha256 = "0dc9kvr6i7sh91cyhzlbx2bchwg84rfa4679ccppzjf0y65dv8p4";
+  };
+
+  buildInputs = [ gst_plugins_base gstreamer pkgconfig ];
+
+  meta = {
+    homepage = "http://gstreamer.freedesktop.org/modules/gnonlin.html";
+    description = "Gstreamer Non-Linear Multimedia Editing Plugins";
+    license = stdenv.lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-ffmpeg/default.nix b/pkgs/development/libraries/gstreamer/0.10/gst-ffmpeg/default.nix
new file mode 100644
index 000000000000..89b6e73e6b6d
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-ffmpeg/default.nix
@@ -0,0 +1,29 @@
+{ fetchurl, stdenv, pkgconfig, gst_plugins_base, bzip2, yasm, orc
+, useInternalFfmpeg ? false, ffmpeg ? null }:
+
+stdenv.mkDerivation rec {
+  name = "gst-ffmpeg-0.10.13";
+
+  src = fetchurl {
+    urls = [
+      "http://gstreamer.freedesktop.org/src/gst-ffmpeg/${name}.tar.bz2"
+      "mirror://gentoo/distfiles/${name}.tar.bz2"
+      ];
+    sha256 = "0qmvgwcfybci78sd73mhvm4bsb7l0xsk9yljrgik80g011ds1z3n";
+  };
+
+  # Upstream strongly recommends against using --with-system-ffmpeg,
+  # but we do it anyway because we're so hardcore (and we don't want
+  # multiple copies of ffmpeg).
+  configureFlags = stdenv.lib.optionalString (!useInternalFfmpeg) "--with-system-ffmpeg";
+
+  buildInputs =
+    [ pkgconfig bzip2 gst_plugins_base orc ]
+    ++ (if useInternalFfmpeg then [ yasm ] else [ ffmpeg ]);
+
+  meta = {
+    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
+    description = "GStreamer's plug-in using FFmpeg";
+    license = stdenv.lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-bad/default.nix b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-bad/default.nix
new file mode 100644
index 000000000000..988d1bba258a
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-bad/default.nix
@@ -0,0 +1,30 @@
+{ fetchurl, stdenv, pkgconfig, glib, gstreamer, gst_plugins_base
+, libdvdnav, libdvdread, orc }:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-bad-0.10.23";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-bad/${name}.tar.bz2"
+      "mirror://gentoo/distfiles/${name}.tar.bz2"
+      ];
+    sha256 = "148lw51dm6pgw8vc6v0fpvm7p233wr11nspdzmvq7bjp2cd7vbhf";
+  };
+
+  buildInputs =
+    [ pkgconfig glib gstreamer gst_plugins_base libdvdnav libdvdread orc ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "‘Bad’ (potentially low quality) plug-ins for GStreamer";
+
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.linux;
+
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/default.nix b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/default.nix
new file mode 100644
index 000000000000..eb55ae874e5a
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/default.nix
@@ -0,0 +1,52 @@
+{ fetchurl, stdenv, pkgconfig, python, gstreamer, xorg, alsaLib, cdparanoia
+, libogg, libtheora, libvorbis, freetype, pango, liboil, glib, cairo, orc
+, libintlOrEmpty
+, # Whether to build no plugins that have external dependencies
+  # (except the ALSA plugin).
+  minimalDeps ? false
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-base-0.10.36";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-base/${name}.tar.xz"
+      "mirror://gentoo/distfiles/${name}.tar.xz"
+      ];
+    sha256 = "0jp6hjlra98cnkal4n6bdmr577q8mcyp3c08s3a02c4hjhw5rr0z";
+  };
+
+  patchPhase = ''
+    sed -i 's@/bin/echo@echo@g' configure
+    sed -i -e 's/^   /\t/' docs/{libs,plugins}/Makefile.in
+
+    patch -p1 < ${./gcc-4.9.patch}
+  '';
+
+  # TODO : v4l, libvisual
+  buildInputs =
+    [ pkgconfig glib cairo orc ]
+    # can't build alsaLib on darwin
+    ++ stdenv.lib.optional (!stdenv.isDarwin) alsaLib
+    ++ stdenv.lib.optionals (!minimalDeps)
+      [ xorg.xlibsWrapper xorg.libXv libogg libtheora libvorbis freetype pango
+        liboil ]
+    # can't build cdparanoia on darwin
+    ++ stdenv.lib.optional (!minimalDeps && !stdenv.isDarwin) cdparanoia
+    ++ libintlOrEmpty;
+
+  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
+
+  propagatedBuildInputs = [ gstreamer ];
+
+  postInstall = "rm -rf $out/share/gtk-doc";
+
+  meta = with stdenv.lib; {
+    homepage    = http://gstreamer.freedesktop.org;
+    description = "Base plug-ins for GStreamer";
+    license     = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ lovek323 ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/gcc-4.9.patch b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/gcc-4.9.patch
new file mode 100644
index 000000000000..fd9f6ea240d2
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-base/gcc-4.9.patch
@@ -0,0 +1,38 @@
+https://bugzilla.gnome.org/show_bug.cgi?id=670690
+
+From 9bd5a7ae5435469c3557a3d70e762791cb3dc5c7 Mon Sep 17 00:00:00 2001
+From: Antoine Jacoutot <ajacoutot@gnome.org>
+Date: Mon, 20 Jan 2014 15:44:09 +0100
+Subject: [PATCH] audioresample: fix build on BSD
+
+On i386, EMMINTRIN is defined but not usable without sse so check for
+__SSE__ and __SSE2__ as well.
+
+https://bugzilla.gnome.org/show_bug.cgi?id=670690
+---
+ gst/audioresample/resample.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/gst/audioresample/resample.c b/gst/audioresample/resample.c
+index 98d006c..481fa01 100644
+--- a/gst/audioresample/resample.c
++++ b/gst/audioresample/resample.c
+@@ -77,13 +77,13 @@
+ #define EXPORT G_GNUC_INTERNAL
+ 
+ #ifdef _USE_SSE
+-#ifndef HAVE_XMMINTRIN_H
++#if !defined(__SSE__) || !defined(HAVE_XMMINTRIN_H)
+ #undef _USE_SSE
+ #endif
+ #endif
+ 
+ #ifdef _USE_SSE2
+-#ifndef HAVE_EMMINTRIN_H
++#if !defined(__SSE2__) || !defined(HAVE_XMMINTRIN_H)
+ #undef _USE_SSE2
+ #endif
+ #endif
+-- 
+1.8.5.3
+
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/default.nix b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/default.nix
new file mode 100644
index 000000000000..191c1f6b0f2c
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/default.nix
@@ -0,0 +1,52 @@
+{ fetchurl, stdenv, pkgconfig, gst_plugins_base, aalib, cairo
+, flac, libjpeg, zlib, speex, libpng, libdv, libcaca, libvpx
+, libiec61883, libavc1394, taglib, libpulseaudio, gdk_pixbuf, orc
+, glib, gstreamer, bzip2, libsoup, libshout, ncurses, libintlOrEmpty
+, # Whether to build no plugins that have external dependencies
+  # (except the PulseAudio plugin).
+  minimalDeps ? false
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-good-0.10.31";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-good/${name}.tar.bz2"
+      "mirror://gentoo/distfiles/${name}.tar.bz2"
+      ];
+    sha256 = "1ijswgcrdp243mfsyza31fpzq6plz40p4b83vkr2x4x7807889vy";
+  };
+
+  patches = [ ./v4l.patch ./linux-headers-3.9.patch ];
+
+  configureFlags = "--enable-experimental --disable-oss";
+
+  buildInputs =
+    [ pkgconfig glib gstreamer gst_plugins_base ]
+    ++ stdenv.lib.optional stdenv.isLinux [ libpulseaudio ]
+    ++ libintlOrEmpty
+    ++ stdenv.lib.optionals (!minimalDeps)
+      [ aalib libcaca cairo libdv flac libjpeg libpng speex
+        taglib bzip2 libvpx gdk_pixbuf orc libsoup libshout ];
+
+  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    substituteInPlace $out/lib/gstreamer-0.10/libgstaasink.la \
+      --replace "${ncurses.dev}/lib" "${ncurses.out}/lib"
+  '';
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "`Good' plug-ins for GStreamer";
+
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.unix;
+
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/linux-headers-3.9.patch b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/linux-headers-3.9.patch
new file mode 100644
index 000000000000..f13d3a166714
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/linux-headers-3.9.patch
@@ -0,0 +1,27 @@
+http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/media-plugins/gst-plugins-v4l2/files/gst-plugins-v4l2-0.10.31-linux-headers-3.9.patch
+
+From 8e633d2059cb835448021cf79becb487aff10975 Mon Sep 17 00:00:00 2001
+From: Bastien Nocera <hadess@hadess.net>
+Date: Mon, 18 Mar 2013 14:59:35 +0000
+Subject: v4l2: fix compilation against newer kernel headers as on FC19
+
+---
+diff --git a/sys/v4l2/v4l2_calls.c b/sys/v4l2/v4l2_calls.c
+index 07d390a..4c10f4f 100644
+--- a/sys/v4l2/v4l2_calls.c
++++ b/sys/v4l2/v4l2_calls.c
+@@ -291,8 +291,12 @@ gst_v4l2_fill_lists (GstV4l2Object * v4l2object)
+         break;
+       case V4L2_CID_HFLIP:
+       case V4L2_CID_VFLIP:
++#ifndef V4L2_CID_PAN_RESET
+       case V4L2_CID_HCENTER:
++#endif
++#ifndef V4L2_CID_TILT_RESET
+       case V4L2_CID_VCENTER:
++#endif
+ #ifdef V4L2_CID_PAN_RESET
+       case V4L2_CID_PAN_RESET:
+ #endif
+--
+cgit v0.9.0.2-2-gbebe
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/v4l.patch b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/v4l.patch
new file mode 100644
index 000000000000..22cff574134f
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-good/v4l.patch
@@ -0,0 +1,11 @@
+diff -ru -x '*~' gst-plugins-good-0.10.31-orig/sys/v4l2/gstv4l2bufferpool.c gst-plugins-good-0.10.31/sys/v4l2/gstv4l2bufferpool.c
+--- gst-plugins-good-0.10.31-orig/sys/v4l2/gstv4l2bufferpool.c	2011-12-30 14:59:13.000000000 +0100
++++ gst-plugins-good-0.10.31/sys/v4l2/gstv4l2bufferpool.c	2013-01-28 17:41:25.549523708 +0100
+@@ -181,7 +181,6 @@
+     GST_LOG_OBJECT (pool->v4l2elem, "  MMAP offset:  %u",
+         ret->vbuffer.m.offset);
+   GST_LOG_OBJECT (pool->v4l2elem, "  length:    %u", ret->vbuffer.length);
+-  GST_LOG_OBJECT (pool->v4l2elem, "  input:     %u", ret->vbuffer.input);
+ 
+   data = (guint8 *) v4l2_mmap (0, ret->vbuffer.length,
+       PROT_READ | PROT_WRITE, MAP_SHARED, pool->video_fd,
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-plugins-ugly/default.nix b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-ugly/default.nix
new file mode 100644
index 000000000000..8e4e662dc3b3
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-plugins-ugly/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, stdenv, pkgconfig, glib, gstreamer, gst_plugins_base
+, libmad, libdvdread, libmpeg2, libcdio, a52dec, x264, orc, lame, libintlOrEmpty }:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-ugly-0.10.19";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.bz2"
+      "mirror://gentoo/distfiles/${name}.tar.bz2"
+      ];
+    sha256 = "1w4d5iz9ffvh43l261zdp997i6s2iwd61lflf755s3sw4xch1a8w";
+  };
+
+  buildInputs =
+    [ pkgconfig glib gstreamer gst_plugins_base libmad libdvdread a52dec x264 orc lame ] ++ libintlOrEmpty;
+
+  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "‘Ugly’ (potentially patent-encumbered) plug-ins for GStreamer";
+
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.unix;
+
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-python/default.nix b/pkgs/development/libraries/gstreamer/0.10/gst-python/default.nix
new file mode 100644
index 000000000000..889f55e50006
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-python/default.nix
@@ -0,0 +1,33 @@
+{ fetchurl, stdenv, pkgconfig, python, gstreamer
+, gst_plugins_base, pygobject
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-python-0.10.22";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-python/${name}.tar.bz2"
+      "mirror://gentoo/distfiles/${name}.tar.bz2"
+      ];
+    sha256 = "0y1i4n5m1diljqr9dsq12anwazrhbs70jziich47gkdwllcza9lg";
+  };
+
+  # Need to disable the testFake test case due to bug in pygobject.
+  # See https://bugzilla.gnome.org/show_bug.cgi?id=692479
+  patches = [ ./disable-testFake.patch ];
+
+  buildInputs =
+    [ pkgconfig gst_plugins_base pygobject ]
+    ;
+
+  propagatedBuildInputs = [ gstreamer python ];
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "Python bindings for GStreamer";
+
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gst-python/disable-testFake.patch b/pkgs/development/libraries/gstreamer/0.10/gst-python/disable-testFake.patch
new file mode 100644
index 000000000000..d0c9960e5d22
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gst-python/disable-testFake.patch
@@ -0,0 +1,56 @@
+diff -Nurp gst-python-0.10.22.orig/testsuite/test_bin.py gst-python-0.10.22/testsuite/test_bin.py
+--- gst-python-0.10.22.orig/testsuite/test_bin.py	2014-10-29 18:58:00.921827721 +0100
++++ gst-python-0.10.22/testsuite/test_bin.py	2014-10-29 19:00:32.019353092 +0100
+@@ -131,52 +131,6 @@ class BinAddRemove(TestCase):
+         self.assertRaises(gst.AddError, self.bin.add, src, sink)
+         self.bin.remove(src, sink)
+         self.assertRaises(gst.RemoveError, self.bin.remove, src, sink)
+-
+-class Preroll(TestCase):
+-    def setUp(self):
+-        TestCase.setUp(self)
+-        self.bin = gst.Bin('bin')
+-
+-    def tearDown(self):
+-        # FIXME: wait for state change thread to settle down
+-        while self.bin.__gstrefcount__ > 1:
+-            time.sleep(0.1)
+-        self.assertEquals(self.bin.__gstrefcount__, 1)
+-        del self.bin
+-        TestCase.tearDown(self)
+-
+-    def testFake(self):
+-        src = gst.element_factory_make('fakesrc')
+-        sink = gst.element_factory_make('fakesink')
+-        self.bin.add(src)
+-
+-        # bin will go to paused, src pad task will start and error out
+-        self.bin.set_state(gst.STATE_PAUSED)
+-        ret = self.bin.get_state()
+-        self.assertEquals(ret[0], gst.STATE_CHANGE_SUCCESS)
+-        self.assertEquals(ret[1], gst.STATE_PAUSED)
+-        self.assertEquals(ret[2], gst.STATE_VOID_PENDING)
+-
+-        # adding the sink will cause the bin to go in preroll mode
+-        gst.debug('adding sink and setting to PAUSED, should cause preroll')
+-        self.bin.add(sink)
+-        sink.set_state(gst.STATE_PAUSED)
+-        ret = self.bin.get_state(timeout=0)
+-        self.assertEquals(ret[0], gst.STATE_CHANGE_ASYNC)
+-        self.assertEquals(ret[1], gst.STATE_PAUSED)
+-        self.assertEquals(ret[2], gst.STATE_PAUSED)
+-
+-        # to actually complete preroll, we need to link and re-enable fakesrc
+-        src.set_state(gst.STATE_READY)
+-        src.link(sink)
+-        src.set_state(gst.STATE_PAUSED)
+-        ret = self.bin.get_state()
+-        self.assertEquals(ret[0], gst.STATE_CHANGE_SUCCESS)
+-        self.assertEquals(ret[1], gst.STATE_PAUSED)
+-        self.assertEquals(ret[2], gst.STATE_VOID_PENDING)
+-
+-        self.bin.set_state(gst.STATE_NULL)
+-        self.bin.get_state()
+  
+ class ConstructorTest(TestCase):
+     def testGood(self):
diff --git a/pkgs/development/libraries/gstreamer/0.10/gstreamer/darwin.patch b/pkgs/development/libraries/gstreamer/0.10/gstreamer/darwin.patch
new file mode 100644
index 000000000000..67dfc34434db
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gstreamer/darwin.patch
@@ -0,0 +1,14 @@
+diff --git a/gst/gstdatetime.c b/gst/gstdatetime.c
+index 60f709f..cdc7e75 100644
+--- a/gst/gstdatetime.c
++++ b/gst/gstdatetime.c
+@@ -21,8 +21,8 @@
+ #include "config.h"
+ #endif
+ 
+-#include "glib-compat-private.h"
+ #include "gst_private.h"
++#include "glib-compat-private.h"
+ #include "gstdatetime.h"
+ #include <glib.h>
+ #include <math.h>
diff --git a/pkgs/development/libraries/gstreamer/0.10/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/0.10/gstreamer/default.nix
new file mode 100644
index 000000000000..07b846f35b42
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gstreamer/default.nix
@@ -0,0 +1,58 @@
+{ fetchurl, stdenv, perl, bison, flex, pkgconfig, glib, libxml2, libintlOrEmpty }:
+
+stdenv.mkDerivation rec {
+  name = "gstreamer-0.10.36";
+
+  src = fetchurl {
+    urls =
+      [ "${meta.homepage}/src/gstreamer/${name}.tar.xz"
+        "mirror://gentoo/distfiles/${name}.tar.xz"
+      ];
+    sha256 = "1nkid1n2l3rrlmq5qrf5yy06grrkwjh3yxl5g0w58w0pih8allci";
+  };
+
+  buildInputs = [ perl bison flex pkgconfig ];
+  propagatedBuildInputs = [ glib libxml2 ] ++ libintlOrEmpty;
+
+  patchPhase = ''
+    sed -i -e 's/^   /\t/' docs/gst/Makefile.in docs/libs/Makefile.in docs/plugins/Makefile.in
+  ''
+  + stdenv.lib.optionalString stdenv.isDarwin ''
+    # Applying this patch manually to avoid a rebuild on Linux. Feel free to refactor later
+    # See https://trac.macports.org/ticket/40783 for explanation of patch
+    patch -p1 < ${./darwin.patch}
+  '';
+
+  configureFlags = ''
+    --disable-examples --enable-failing-tests --localstatedir=/var --disable-gtk-doc --disable-docbook
+  '';
+
+  postInstall = ''
+    # Hm, apparently --disable-gtk-doc is ignored...
+    rm -rf $out/share/gtk-doc
+
+    paxmark m $out/bin/gst-launch* $out/libexec/gstreamer-*/gst-plugin-scanner
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "Library for constructing graphs of media-handling components";
+
+    longDescription = ''
+      GStreamer is a library for constructing graphs of media-handling
+      components.  The applications it supports range from simple
+      Ogg/Vorbis playback, audio/video streaming to complex audio
+      (mixing) and video (non-linear editing) processing.
+
+      Applications can take advantage of advances in codec and filter
+      technology transparently.  Developers can add new codecs and
+      filters by writing a simple plugin with a clean, generic
+      interface.
+    '';
+
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/gstreamer/setup-hook.sh b/pkgs/development/libraries/gstreamer/0.10/gstreamer/setup-hook.sh
new file mode 100644
index 000000000000..e89aeda5bc1c
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gstreamer/setup-hook.sh
@@ -0,0 +1,8 @@
+addGstreamerLibPath () {
+    if test -d "$1/lib/gstreamer-0.10"
+    then
+        export GST_PLUGIN_SYSTEM_PATH="${GST_PLUGIN_SYSTEM_PATH}${GST_PLUGIN_SYSTEM_PATH:+:}$1/lib/gstreamer-0.10"
+    fi
+}
+
+envHooks+=(addGstreamerLibPath)
diff --git a/pkgs/development/libraries/gstreamer/0.10/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/0.10/gstreamermm/default.nix
new file mode 100644
index 000000000000..ce6ae9318363
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/gstreamermm/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, glibmm, gstreamer, gst_plugins_base, libsigcxx, libxmlxx, pkgconfig }:
+
+let
+  ver_maj = "0.10";
+  ver_min = "11";
+in
+stdenv.mkDerivation rec {
+  name = "gstreamermm-${ver_maj}.${ver_min}";
+
+  src = fetchurl {
+    url    = "mirror://gnome/sources/gstreamermm/${ver_maj}/gstreamermm-${ver_maj}.${ver_min}.tar.xz";
+    sha256 = "12b5f377363594a69cb79f2f5cd0a8b1813ca6553680c3216e6354cfd682ebc6";
+  };
+ 
+  doCheck = false; # Tests require pulseaudio in /homeless-shelter
+
+  propagatedBuildInputs = [
+    glibmm gstreamer gst_plugins_base libsigcxx libxmlxx
+  ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = with stdenv.lib; {
+    description = "C++ bindings for the GStreamer streaming multimedia library";
+    homepage = http://www.gtkmm.org/;
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ plcplc ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/boost1.48.patch b/pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/boost1.48.patch
new file mode 100644
index 000000000000..c48eec68a640
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/boost1.48.patch
@@ -0,0 +1,49 @@
+Description: Work around moc limitations
+ Some parts of Boost, introduced in Boost 1.48 are not
+ understood by the limited C++ parser of moc.  This
+ patch defines header guards that prevent the troublesome boost
+ headers from being processed.
+Bug-Debian: #653796
+Author: Tobias Frost <tobi@coldtobi.de>
+Reviewed-By: Steve Robbins <smr@debian.org>
+
+--- a/src/QGlib/connect.h
++++ b/src/QGlib/connect.h
+@@ -19,6 +19,11 @@
+ #ifndef QGLIB_CONNECT_H
+ #define QGLIB_CONNECT_H
+ 
++#ifdef Q_MOC_RUN
++#define BOOST_TT_HAS_OPERATOR_HPP_INCLUDED
++#endif
++
++
+ #include "global.h"
+ #include "quark.h"
+ #include <QtCore/QObject>
+--- a/src/QGst/bin.h
++++ b/src/QGst/bin.h
+@@ -19,6 +19,10 @@
+ #ifndef QGST_BIN_H
+ #define QGST_BIN_H
+ 
++#ifdef Q_MOC_RUN
++#define BOOST_TT_HAS_OPERATOR_HPP_INCLUDED
++#endif
++
+ #include "element.h"
+ #include "childproxy.h"
+ 
+--- a/src/QGst/Ui/videowidget.h
++++ b/src/QGst/Ui/videowidget.h
+@@ -19,6 +19,10 @@
+ #ifndef QGST_UI_VIDEOWIDGET_H
+ #define QGST_UI_VIDEOWIDGET_H
+ 
++#ifdef Q_MOC_RUN
++#define BOOST_TT_HAS_OPERATOR_HPP_INCLUDED
++#endif
++
+ #include "global.h"
+ #include "../element.h"
+ #include <QtGui/QWidget>
diff --git a/pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/default.nix b/pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/default.nix
new file mode 100644
index 000000000000..c0cab607062d
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/0.10/qt-gstreamer/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, gstreamer, gst_plugins_base, boost, glib, qt4, cmake
+, automoc4, flex, bison, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-0.10.3";
+  pname = "qt-gstreamer";
+
+  src = fetchurl {
+    url = "http://gstreamer.freedesktop.org/src/${pname}/${name}.tar.bz2";
+    sha256 = "1pqg9sxzk8sdrf7pazb5v21hasqai9i4l203gbdqz29w2ll1ybsl";
+  };
+
+  buildInputs = [ gstreamer gst_plugins_base glib qt4 ];
+  propagatedBuildInputs = [ boost ];
+  nativeBuildInputs = [ cmake automoc4 flex bison pkgconfig ];
+
+  cmakeFlags = "-DUSE_QT_PLUGIN_DIR=OFF -DUSE_GST_PLUGIN_DIR=OFF";
+
+  patches = [ ./boost1.48.patch ];
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/default.nix b/pkgs/development/libraries/gstreamer/1.8/default.nix
new file mode 100644
index 000000000000..6e3ed57738b7
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/default.nix
@@ -0,0 +1,40 @@
+{ pkgs, ffmpeg-full, libva-full, boost155 }:
+let
+  callPackage = pkgs.newScope (pkgs // gst_all);
+  gst_all = rec {
+    gstreamer = callPackage ./gstreamer { };
+
+    gstreamermm = callPackage ./gstreamermm { };
+
+    gnonlin = callPackage ./gnonlin { };
+
+    gst-plugins-base = callPackage ./gst-plugins-base { };
+
+    gst-plugins-good = callPackage ./gst-plugins-good { };
+
+    gst-plugins-bad = callPackage ./gst-plugins-bad { };
+
+    gst-plugins-ugly = callPackage ./gst-plugins-ugly { };
+
+    gst-python = callPackage ./gst-python { };
+
+    gst-libav = callPackage ./gst-libav {
+      ffmpeg = ffmpeg-full;
+    };
+
+    # TODO: gnonlin is deprecated in gst-editing-services, better switch to nle
+    # (Non Linear Engine).
+    gst-editing-services = callPackage ./gst-editing-services { };
+
+    gst-vaapi = callPackage ./gst-vaapi {
+      libva = libva-full; # looks also for libva-{x11,wayland}
+    };
+
+    gst-validate = callPackage ./gst-validate { };
+
+    qt-gstreamer = callPackage ./qt-gstreamer {
+      boost = boost155;
+    };
+  };
+in
+  gst_all
diff --git a/pkgs/development/libraries/gstreamer/1.8/gnonlin/default.nix b/pkgs/development/libraries/gstreamer/1.8/gnonlin/default.nix
new file mode 100644
index 000000000000..db29413476f6
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gnonlin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, pkgconfig
+, gst-plugins-base
+}:
+
+stdenv.mkDerivation rec {
+  name = "gnonlin-1.4.0";
+
+  meta = with stdenv.lib; {
+    description = "Gstreamer Non-Linear Multimedia Editing Plugins";
+    homepage    = "http://gstreamer.freedesktop.org";
+    longDescription = ''
+      Gnonlin is a library built on top of GStreamer which provides 
+      support for writing non-linear audio and video editing
+      applications. It introduces the concept of a timeline.
+    '';
+    license     = licenses.lgpl2Plus;
+    platforms   = platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gnonlin/${name}.tar.xz";
+    sha256 = "0zv60rq2h736a6fivd3a3wp59dj1jar7b2vwzykahvl168b7wrid";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  propagatedBuildInputs = [ gst-plugins-base ];
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-editing-services/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-editing-services/default.nix
new file mode 100644
index 000000000000..836bcb6ce668
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-editing-services/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, pkgconfig, python, gobjectIntrospection
+, gnonlin, libxml2, flex, perl
+}:
+
+stdenv.mkDerivation rec {
+  name = "gstreamer-editing-services-1.8.2";
+
+  meta = with stdenv.lib; {
+    description = "Library for creation of audio/video non-linear editors";
+    homepage    = "http://gstreamer.freedesktop.org";
+    license     = licenses.lgpl2Plus;
+    platforms   = platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gstreamer-editing-services/${name}.tar.xz";
+    sha256 = "a1d57ff9461407cca1f6e7a9f31a5bdb73f73f33c488a3e3318b27e10a4332ae";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig python gobjectIntrospection flex perl ];
+
+  propagatedBuildInputs = [ gnonlin libxml2 ];
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-libav/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-libav/default.nix
new file mode 100644
index 000000000000..0b86e7d74b53
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-libav/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, fetchurl, pkgconfig, python, yasm
+, gst-plugins-base, orc, bzip2
+, withSystemLibav ? true, ffmpeg ? null
+}:
+
+# Note that since gst-libav-1.6, libav is actually ffmpeg. See
+# http://gstreamer.freedesktop.org/releases/1.6/ for more info.
+
+assert withSystemLibav -> ffmpeg != null;
+
+stdenv.mkDerivation rec {
+  name = "gst-libav-1.8.2";
+
+  meta = {
+    homepage = "http://gstreamer.freedesktop.org";
+    license = stdenv.lib.licenses.lgpl2Plus;
+    platforms = stdenv.lib.platforms.linux;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gst-libav/${name}.tar.xz";
+    sha256 = "b5f3c7a27b39b5f5c2f0bfd546b0c655020faf6b38d27b64b346c43e5ebf687a";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  configureFlags = lib.optionalString withSystemLibav "--with-system-libav";
+
+  nativeBuildInputs = [ pkgconfig python ] ++
+    lib.optional (!withSystemLibav) yasm;
+
+  buildInputs = [ gst-plugins-base orc bzip2 ] ++
+    lib.optional withSystemLibav ffmpeg
+    ;
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-plugins-bad/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-bad/default.nix
new file mode 100644
index 000000000000..ffe21d437922
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-bad/default.nix
@@ -0,0 +1,58 @@
+{ stdenv, fetchurl, pkgconfig, python, gst-plugins-base, orc
+, faacSupport ? false, faac ? null
+, faad2, libass, libkate, libmms
+, libmodplug, mpeg2dec, mpg123
+, openjpeg, libopus, librsvg
+, wildmidi, fluidsynth, libvdpau, wayland
+, libwebp, xvidcore, gnutls, mjpegtools
+, mesa, libintlOrEmpty
+}:
+
+assert faacSupport -> faac != null;
+
+let
+  inherit (stdenv.lib) optional optionalString;
+in
+stdenv.mkDerivation rec {
+  name = "gst-plugins-bad-1.8.2";
+
+  meta = with stdenv.lib; {
+    description = "Gstreamer Bad Plugins";
+    homepage    = "http://gstreamer.freedesktop.org";
+    longDescription = ''
+      a set of plug-ins that aren't up to par compared to the
+      rest.  They might be close to being good quality, but they're missing
+      something - be it a good code review, some documentation, a set of tests,
+      a real live maintainer, or some actual wide use.
+    '';
+    license     = licenses.lgpl2Plus;
+    platforms   = platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gst-plugins-bad/${name}.tar.xz";
+    sha256 = "d7995317530c8773ec088f94d9320909d41da61996b801ebacce9a56af493f97";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig python ];
+
+  buildInputs = [
+    gst-plugins-base orc
+    faad2 libass libkate libmms
+    libmodplug mpeg2dec mpg123
+    openjpeg libopus librsvg
+    fluidsynth libvdpau
+    libwebp xvidcore gnutls mesa
+    mjpegtools
+  ]
+    ++ libintlOrEmpty
+    ++ optional faacSupport faac
+    ++ optional stdenv.isLinux wayland
+    # wildmidi requires apple's OpenAL
+    # TODO: package apple's OpenAL, fix wildmidi, include on Darwin
+    ++ optional (!stdenv.isDarwin) wildmidi;
+
+  LDFLAGS = optionalString stdenv.isDarwin "-lintl";
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-plugins-base/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-base/default.nix
new file mode 100644
index 000000000000..76f2662ec43c
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-base/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchurl, pkgconfig, python, gstreamer, gobjectIntrospection
+, orc, alsaLib, libXv, pango, libtheora
+, cdparanoia, libvisual, libintlOrEmpty
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-base-1.8.2";
+
+  meta = {
+    description = "Base plugins and helper libraries";
+    homepage = "http://gstreamer.freedesktop.org";
+    license = stdenv.lib.licenses.lgpl2Plus;
+    platforms = stdenv.lib.platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gst-plugins-base/${name}.tar.xz";
+    sha256 = "9d7109c8fb0a5dec8edb17b0053c59a46aba7ddf48dc48ea822ebbbd4339d38d";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [
+    pkgconfig python gobjectIntrospection
+  ];
+
+  buildInputs = [
+    orc libXv pango libtheora cdparanoia
+  ]
+  ++ libintlOrEmpty
+  ++ stdenv.lib.optional stdenv.isLinux alsaLib
+  ++ stdenv.lib.optional (!stdenv.isDarwin) libvisual;
+
+  propagatedBuildInputs = [ gstreamer ];
+
+  configureFlags = if stdenv.isDarwin then [
+    # Does not currently build on Darwin
+    "--disable-libvisual"
+    # Undefined symbols _cdda_identify and _cdda_identify_scsi in cdparanoia
+    "--disable-cdparanoia"
+  ] else null;
+
+  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
+
+  enableParallelBuilding = true;
+}
+
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-plugins-good/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-good/default.nix
new file mode 100644
index 000000000000..1bd80cfa1c7b
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-good/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchurl, pkgconfig, python
+, gst-plugins-base, orc, bzip2
+, libv4l, libdv, libavc1394, libiec61883
+, libvpx, speex, flac, taglib, libshout
+, cairo, gdk_pixbuf, aalib, libcaca
+, libsoup, libpulseaudio, libintlOrEmpty
+}:
+
+let
+  inherit (stdenv.lib) optionals optionalString;
+in
+stdenv.mkDerivation rec {
+  name = "gst-plugins-good-1.8.2";
+
+  meta = with stdenv.lib; {
+    description = "Gstreamer Good Plugins";
+    homepage    = "http://gstreamer.freedesktop.org";
+    longDescription = ''
+      a set of plug-ins that we consider to have good quality code,
+      correct functionality, our preferred license (LGPL for the plug-in
+      code, LGPL or LGPL-compatible for the supporting library).
+    '';
+    license     = licenses.lgpl2Plus;
+    platforms   = platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gst-plugins-good/${name}.tar.xz";
+    sha256 = "8d7549118a3b7a009ece6bb38a05b66709c551d32d2adfd89eded4d1d7a23944";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig python ];
+
+  buildInputs = [
+    gst-plugins-base orc bzip2
+    libdv libvpx speex flac taglib
+    cairo gdk_pixbuf aalib libcaca
+    libsoup libshout
+  ]
+  ++ libintlOrEmpty
+  ++ optionals stdenv.isLinux [ libv4l libpulseaudio libavc1394 libiec61883 ];
+
+  preFixup = ''
+    mkdir -p "$dev/lib/gstreamer-1.0"
+    mv "$out/lib/gstreamer-1.0/"*.la "$dev/lib/gstreamer-1.0"
+  '';
+
+  LDFLAGS = optionalString stdenv.isDarwin "-lintl";
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-plugins-ugly/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-ugly/default.nix
new file mode 100644
index 000000000000..65490c7db244
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-plugins-ugly/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, pkgconfig, python
+, gst-plugins-base, orc
+, a52dec, libcdio, libdvdread
+, lame, libmad, libmpeg2, x264, libintlOrEmpty
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-ugly-1.8.2";
+
+  meta = with stdenv.lib; {
+    description = "Gstreamer Ugly Plugins";
+    homepage    = "http://gstreamer.freedesktop.org";
+    longDescription = ''
+      a set of plug-ins that have good quality and correct functionality,
+      but distributing them might pose problems.  The license on either
+      the plug-ins or the supporting libraries might not be how we'd
+      like. The code might be widely known to present patent problems.
+    '';
+    license     = licenses.lgpl2Plus;
+    platforms   = platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.xz";
+    sha256 = "9c5b33a2a98fc1d6d6c99a1b536b1fb2de45f53cc8bf8ab85a8b8141fed1a8ac";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig python ];
+
+  buildInputs = [
+    gst-plugins-base orc
+    a52dec libcdio libdvdread
+    lame libmad libmpeg2 x264
+  ] ++ libintlOrEmpty;
+
+  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-python/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-python/default.nix
new file mode 100644
index 000000000000..53e094f7ce75
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-python/default.nix
@@ -0,0 +1,39 @@
+{ fetchurl, stdenv, pkgconfig, python
+, gst-plugins-base, pygobject3
+, ncurses
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-python-1.8.2";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-python/${name}.tar.xz"
+      "mirror://gentoo/distfiles/${name}.tar.xz"
+      ];
+    sha256 = "15sdfa6lq5pswvi09vk51cs30yf8wr2rlm9myhb4q0c2jhiial2g";
+  };
+
+  patches = [ ./different-path-with-pygobject.patch ];
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig python ];
+
+  # XXX: in the Libs.private field of python3.pc
+  buildInputs = [ ncurses ];
+
+  preConfigure = ''
+    export configureFlags="$configureFlags --with-pygi-overrides-dir=$out/lib/${python.libPrefix}/site-packages/gi/overrides"
+  '';
+
+  propagatedBuildInputs = [ gst-plugins-base pygobject3 ];
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "Python bindings for GStreamer";
+
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-python/different-path-with-pygobject.patch b/pkgs/development/libraries/gstreamer/1.8/gst-python/different-path-with-pygobject.patch
new file mode 100644
index 000000000000..7326b3630f70
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-python/different-path-with-pygobject.patch
@@ -0,0 +1,20 @@
+diff -Nru gst-python-1.2.0-orig/gi/overrides/Makefile.in gst-python-1.2.0/gi/overrides/Makefile.in
+--- gst-python-1.2.0-orig/gi/overrides/Makefile.in	2014-03-22 21:47:56.235364405 +0800
++++ gst-python-1.2.0/gi/overrides/Makefile.in	2014-03-22 21:48:28.737958066 +0800
+@@ -356,7 +356,7 @@
+ 
+ # We install everything in the gi/overrides folder
+ pygioverridesdir = $(PYGI_OVERRIDES_DIR)
+-pygioverrides_PYTHON = Gst.py GstPbutils.py
++pygioverrides_PYTHON = Gst.py GstPbutils.py __init__.py
+ pygioverridesexecdir = $(PYGI_OVERRIDES_DIR)
+ EXTRA_DIST = Gst.py
+ INCLUDES = $(PYTHON_INCLUDES)
+diff -Nru gst-python-1.2.0-orig/gi/overrides/__init__.py gst-python-1.2.0/gi/overrides/__init__.py
+--- gst-python-1.2.0-orig/gi/overrides/__init__.py	1970-01-01 08:00:00.000000000 +0800
++++ gst-python-1.2.0/gi/overrides/__init__.py	2014-03-22 21:48:15.442124287 +0800
+@@ -0,0 +1,4 @@
++from pkgutil import extend_path
++
++__path__ = extend_path(__path__, __name__)
++print(__path__, __name__)
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-vaapi/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-vaapi/default.nix
new file mode 100644
index 000000000000..18394193706a
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-vaapi/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, pkgconfig, gst-plugins-base, bzip2, libva, wayland
+, libdrm, udev, xorg, mesa, yasm, gstreamer, gst-plugins-bad, nasm
+, libvpx
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-vaapi-${version}";
+  version = "0.7.0";
+
+  src = fetchurl {
+    url = "${meta.homepage}/software/vaapi/releases/gstreamer-vaapi/gstreamer-vaapi-${version}.tar.bz2";
+    sha256 = "14jal2g5mf8r59w8420ixl3kg50vcmy56446ncwd0xrizd6yms5b";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = with stdenv.lib; [ pkgconfig bzip2 ];
+
+  buildInputs = [
+    gstreamer gst-plugins-base gst-plugins-bad libva wayland libdrm udev
+    xorg.libX11 xorg.libXext xorg.libXv xorg.libXrandr xorg.libSM xorg.libICE mesa nasm libvpx
+  ];
+
+  preConfigure = "
+    export GST_PLUGIN_PATH_1_0=$out/lib/gstreamer-1.0
+    mkdir -p $GST_PLUGIN_PATH_1_0
+    ";
+  configureFlags = "--disable-builtin-libvpx --with-gstreamer-api=1.0";
+
+  meta = {
+    homepage = "http://www.freedesktop.org";
+    license = stdenv.lib.licenses.lgpl21Plus;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gst-validate/default.nix b/pkgs/development/libraries/gstreamer/1.8/gst-validate/default.nix
new file mode 100644
index 000000000000..a837a94eac7a
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gst-validate/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, pkgconfig, gstreamer, gst-plugins-base
+, python, gobjectIntrospection
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-validate-1.8.2";
+
+  meta = {
+    description = "Integration testing infrastructure for the GStreamer framework";
+    homepage = "http://gstreamer.freedesktop.org";
+    license = stdenv.lib.licenses.lgpl2Plus;
+    platforms = stdenv.lib.platforms.unix;
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gst-validate/${name}.tar.xz";
+    sha256 = "33c5b585c5ca1659fe6c09fdf02e45d8132c0d386b405bf527b14ab481a0bafe";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [
+    pkgconfig gobjectIntrospection
+  ];
+
+  buildInputs = [
+    python
+  ];
+
+  propagatedBuildInputs = [ gstreamer gst-plugins-base ];
+
+  enableParallelBuilding = true;
+}
+
diff --git a/pkgs/development/libraries/gstreamer/1.8/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/1.8/gstreamer/default.nix
new file mode 100644
index 000000000000..43aec752054f
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gstreamer/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchurl, pkgconfig, perl, bison, flex, python, gobjectIntrospection
+, glib, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  name = "gstreamer-1.8.2";
+
+  meta = {
+    description = "Open source multimedia framework";
+    homepage = "http://gstreamer.freedesktop.org";
+    license = stdenv.lib.licenses.lgpl2Plus;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.ttuegel ];
+  };
+
+  src = fetchurl {
+    url = "${meta.homepage}/src/gstreamer/${name}.tar.xz";
+    sha256 = "9dbebe079c2ab2004ef7f2649fa317cabea1feb4fb5605c24d40744b90918341";
+  };
+
+  outputs = [ "dev" "out" ];
+  outputBin = "dev";
+
+  nativeBuildInputs = [
+    pkgconfig perl bison flex python gobjectIntrospection makeWrapper
+  ];
+
+  propagatedBuildInputs = [ glib ];
+
+  enableParallelBuilding = true;
+
+  preConfigure = ''
+    configureFlagsArray+=("--exec-prefix=$dev")
+  '';
+
+  postInstall = ''
+    for prog in "$out/bin/"*; do
+        wrapProgram "$prog" --prefix GST_PLUGIN_SYSTEM_PATH : "\$(unset _tmp; for profile in \$NIX_PROFILES; do _tmp="\$profile/lib/gstreamer-1.0''$\{_tmp:+:\}\$_tmp"; done; printf "\$_tmp")"
+    done
+  '';
+
+  preFixup = ''
+    moveToOutput "share/bash-completion" "$dev"
+  '';
+
+  setupHook = ./setup-hook.sh;
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/gstreamer/setup-hook.sh b/pkgs/development/libraries/gstreamer/1.8/gstreamer/setup-hook.sh
new file mode 100644
index 000000000000..3dd7812ece6d
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gstreamer/setup-hook.sh
@@ -0,0 +1,9 @@
+addGstreamer1LibPath () {
+    if test -d "$1/lib/gstreamer-1.0"
+    then
+        export GST_PLUGIN_SYSTEM_PATH_1_0="${GST_PLUGIN_SYSTEM_PATH_1_0}${GST_PLUGIN_SYSTEM_PATH_1_0:+:}$1/lib/gstreamer-1.0"
+    fi
+}
+
+envHooks+=(addGstreamer1LibPath)
+
diff --git a/pkgs/development/libraries/gstreamer/1.8/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/1.8/gstreamermm/default.nix
new file mode 100644
index 000000000000..9b7db6d47324
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/gstreamermm/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, pkgconfig, file, glibmm, gst_all_1 }:
+
+let
+  ver_maj = "1.4";
+  ver_min = "3";
+in
+stdenv.mkDerivation rec {
+  name = "gstreamermm-${ver_maj}.${ver_min}";
+
+  src = fetchurl {
+    url    = "mirror://gnome/sources/gstreamermm/${ver_maj}/${name}.tar.xz";
+    sha256 = "0bj6and9b26d32bq90l8nx5wqh2ikkh8dm7qwxyxfdvmrzhixhgi";
+  };
+
+  outputs = [ "dev" "out" ];
+
+  nativeBuildInputs = [ pkgconfig file ];
+
+  propagatedBuildInputs = [ glibmm gst_all_1.gst-plugins-base ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "C++ interface for GStreamer";
+    homepage = http://gstreamer.freedesktop.org/bindings/cplusplus.html;
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ romildo ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/development/libraries/gstreamer/1.8/qt-gstreamer/default.nix b/pkgs/development/libraries/gstreamer/1.8/qt-gstreamer/default.nix
new file mode 100644
index 000000000000..4780e30b27a5
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/1.8/qt-gstreamer/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, fetchpatch, gstreamer, gst-plugins-base, boost, glib, qt4, cmake
+, automoc4, flex, bison, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-1.2.0";
+  pname = "qt-gstreamer";
+
+  src = fetchurl {
+    url = "http://gstreamer.freedesktop.org/src/${pname}/${name}.tar.xz";
+    sha256 = "9f3b492b74cad9be918e4c4db96df48dab9c012f2ae5667f438b64a4d92e8fd4";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://cgit.freedesktop.org/gstreamer/qt-gstreamer/patch/?id=e2ca8094aa8d0eac1c3a98df66fe94ce0c754088";
+      sha256 = "1qps0nlc26d74wk8h96xl5s3d9qrdx6c0ph0zpl1dnc691lgyf6s";
+    })
+  ];
+
+  outputs = [ "dev" "out" ];
+
+  buildInputs = [ gstreamer gst-plugins-base glib qt4 ];
+  propagatedBuildInputs = [ boost ];
+  nativeBuildInputs = [ cmake automoc4 flex bison pkgconfig ];
+
+  cmakeFlags = "-DUSE_QT_PLUGIN_DIR=OFF -DUSE_GST_PLUGIN_DIR=OFF";
+
+  meta = {
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
deleted file mode 100644
index ffe21d437922..000000000000
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python, gst-plugins-base, orc
-, faacSupport ? false, faac ? null
-, faad2, libass, libkate, libmms
-, libmodplug, mpeg2dec, mpg123
-, openjpeg, libopus, librsvg
-, wildmidi, fluidsynth, libvdpau, wayland
-, libwebp, xvidcore, gnutls, mjpegtools
-, mesa, libintlOrEmpty
-}:
-
-assert faacSupport -> faac != null;
-
-let
-  inherit (stdenv.lib) optional optionalString;
-in
-stdenv.mkDerivation rec {
-  name = "gst-plugins-bad-1.8.2";
-
-  meta = with stdenv.lib; {
-    description = "Gstreamer Bad Plugins";
-    homepage    = "http://gstreamer.freedesktop.org";
-    longDescription = ''
-      a set of plug-ins that aren't up to par compared to the
-      rest.  They might be close to being good quality, but they're missing
-      something - be it a good code review, some documentation, a set of tests,
-      a real live maintainer, or some actual wide use.
-    '';
-    license     = licenses.lgpl2Plus;
-    platforms   = platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gst-plugins-bad/${name}.tar.xz";
-    sha256 = "d7995317530c8773ec088f94d9320909d41da61996b801ebacce9a56af493f97";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig python ];
-
-  buildInputs = [
-    gst-plugins-base orc
-    faad2 libass libkate libmms
-    libmodplug mpeg2dec mpg123
-    openjpeg libopus librsvg
-    fluidsynth libvdpau
-    libwebp xvidcore gnutls mesa
-    mjpegtools
-  ]
-    ++ libintlOrEmpty
-    ++ optional faacSupport faac
-    ++ optional stdenv.isLinux wayland
-    # wildmidi requires apple's OpenAL
-    # TODO: package apple's OpenAL, fix wildmidi, include on Darwin
-    ++ optional (!stdenv.isDarwin) wildmidi;
-
-  LDFLAGS = optionalString stdenv.isDarwin "-lintl";
-}
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
deleted file mode 100644
index 76f2662ec43c..000000000000
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python, gstreamer, gobjectIntrospection
-, orc, alsaLib, libXv, pango, libtheora
-, cdparanoia, libvisual, libintlOrEmpty
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-plugins-base-1.8.2";
-
-  meta = {
-    description = "Base plugins and helper libraries";
-    homepage = "http://gstreamer.freedesktop.org";
-    license = stdenv.lib.licenses.lgpl2Plus;
-    platforms = stdenv.lib.platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gst-plugins-base/${name}.tar.xz";
-    sha256 = "9d7109c8fb0a5dec8edb17b0053c59a46aba7ddf48dc48ea822ebbbd4339d38d";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [
-    pkgconfig python gobjectIntrospection
-  ];
-
-  buildInputs = [
-    orc libXv pango libtheora cdparanoia
-  ]
-  ++ libintlOrEmpty
-  ++ stdenv.lib.optional stdenv.isLinux alsaLib
-  ++ stdenv.lib.optional (!stdenv.isDarwin) libvisual;
-
-  propagatedBuildInputs = [ gstreamer ];
-
-  configureFlags = if stdenv.isDarwin then [
-    # Does not currently build on Darwin
-    "--disable-libvisual"
-    # Undefined symbols _cdda_identify and _cdda_identify_scsi in cdparanoia
-    "--disable-cdparanoia"
-  ] else null;
-
-  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
-
-  enableParallelBuilding = true;
-}
-
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
deleted file mode 100644
index 43aec752054f..000000000000
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, perl, bison, flex, python, gobjectIntrospection
-, glib, makeWrapper
-}:
-
-stdenv.mkDerivation rec {
-  name = "gstreamer-1.8.2";
-
-  meta = {
-    description = "Open source multimedia framework";
-    homepage = "http://gstreamer.freedesktop.org";
-    license = stdenv.lib.licenses.lgpl2Plus;
-    platforms = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.ttuegel ];
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gstreamer/${name}.tar.xz";
-    sha256 = "9dbebe079c2ab2004ef7f2649fa317cabea1feb4fb5605c24d40744b90918341";
-  };
-
-  outputs = [ "dev" "out" ];
-  outputBin = "dev";
-
-  nativeBuildInputs = [
-    pkgconfig perl bison flex python gobjectIntrospection makeWrapper
-  ];
-
-  propagatedBuildInputs = [ glib ];
-
-  enableParallelBuilding = true;
-
-  preConfigure = ''
-    configureFlagsArray+=("--exec-prefix=$dev")
-  '';
-
-  postInstall = ''
-    for prog in "$out/bin/"*; do
-        wrapProgram "$prog" --prefix GST_PLUGIN_SYSTEM_PATH : "\$(unset _tmp; for profile in \$NIX_PROFILES; do _tmp="\$profile/lib/gstreamer-1.0''$\{_tmp:+:\}\$_tmp"; done; printf "\$_tmp")"
-    done
-  '';
-
-  preFixup = ''
-    moveToOutput "share/bash-completion" "$dev"
-  '';
-
-  setupHook = ./setup-hook.sh;
-}
diff --git a/pkgs/development/libraries/gstreamer/core/setup-hook.sh b/pkgs/development/libraries/gstreamer/core/setup-hook.sh
deleted file mode 100644
index 3dd7812ece6d..000000000000
--- a/pkgs/development/libraries/gstreamer/core/setup-hook.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-addGstreamer1LibPath () {
-    if test -d "$1/lib/gstreamer-1.0"
-    then
-        export GST_PLUGIN_SYSTEM_PATH_1_0="${GST_PLUGIN_SYSTEM_PATH_1_0}${GST_PLUGIN_SYSTEM_PATH_1_0:+:}$1/lib/gstreamer-1.0"
-    fi
-}
-
-envHooks+=(addGstreamer1LibPath)
-
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
deleted file mode 100644
index d338d5d9ac68..000000000000
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ callPackage, ffmpeg-full, libva-full }:
-
-rec {
-  gstreamer = callPackage ./core { };
-
-  gstreamermm = callPackage ./gstreamermm { };
-
-  gst-plugins-base = callPackage ./base { inherit gstreamer; };
-
-  gst-plugins-good = callPackage ./good { inherit gst-plugins-base; };
-
-  gst-plugins-bad = callPackage ./bad { inherit gst-plugins-base; };
-
-  gst-plugins-ugly = callPackage ./ugly { inherit gst-plugins-base; };
-
-  gst-libav = callPackage ./libav {
-    inherit gst-plugins-base;
-    libav = ffmpeg-full;
-  };
-
-  gnonlin = callPackage ./gnonlin { inherit gst-plugins-base; };
-
-  # TODO: gnonlin is deprecated in gst-editing-services, better switch to nle
-  # (Non Linear Engine).
-  gst-editing-services = callPackage ./ges { inherit gnonlin; };
-
-  gst-vaapi = callPackage ./vaapi {
-    inherit gst-plugins-base gstreamer gst-plugins-bad;
-    libva = libva-full; # looks also for libva-{x11,wayland}
-  };
-
-  gst-validate = callPackage ./validate { inherit gst-plugins-base; };
-}
diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
deleted file mode 100644
index 836bcb6ce668..000000000000
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python, gobjectIntrospection
-, gnonlin, libxml2, flex, perl
-}:
-
-stdenv.mkDerivation rec {
-  name = "gstreamer-editing-services-1.8.2";
-
-  meta = with stdenv.lib; {
-    description = "Library for creation of audio/video non-linear editors";
-    homepage    = "http://gstreamer.freedesktop.org";
-    license     = licenses.lgpl2Plus;
-    platforms   = platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gstreamer-editing-services/${name}.tar.xz";
-    sha256 = "a1d57ff9461407cca1f6e7a9f31a5bdb73f73f33c488a3e3318b27e10a4332ae";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig python gobjectIntrospection flex perl ];
-
-  propagatedBuildInputs = [ gnonlin libxml2 ];
-}
diff --git a/pkgs/development/libraries/gstreamer/gnonlin/default.nix b/pkgs/development/libraries/gstreamer/gnonlin/default.nix
deleted file mode 100644
index db29413476f6..000000000000
--- a/pkgs/development/libraries/gstreamer/gnonlin/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, pkgconfig
-, gst-plugins-base
-}:
-
-stdenv.mkDerivation rec {
-  name = "gnonlin-1.4.0";
-
-  meta = with stdenv.lib; {
-    description = "Gstreamer Non-Linear Multimedia Editing Plugins";
-    homepage    = "http://gstreamer.freedesktop.org";
-    longDescription = ''
-      Gnonlin is a library built on top of GStreamer which provides 
-      support for writing non-linear audio and video editing
-      applications. It introduces the concept of a timeline.
-    '';
-    license     = licenses.lgpl2Plus;
-    platforms   = platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gnonlin/${name}.tar.xz";
-    sha256 = "0zv60rq2h736a6fivd3a3wp59dj1jar7b2vwzykahvl168b7wrid";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  propagatedBuildInputs = [ gst-plugins-base ];
-}
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
deleted file mode 100644
index 1bd80cfa1c7b..000000000000
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python
-, gst-plugins-base, orc, bzip2
-, libv4l, libdv, libavc1394, libiec61883
-, libvpx, speex, flac, taglib, libshout
-, cairo, gdk_pixbuf, aalib, libcaca
-, libsoup, libpulseaudio, libintlOrEmpty
-}:
-
-let
-  inherit (stdenv.lib) optionals optionalString;
-in
-stdenv.mkDerivation rec {
-  name = "gst-plugins-good-1.8.2";
-
-  meta = with stdenv.lib; {
-    description = "Gstreamer Good Plugins";
-    homepage    = "http://gstreamer.freedesktop.org";
-    longDescription = ''
-      a set of plug-ins that we consider to have good quality code,
-      correct functionality, our preferred license (LGPL for the plug-in
-      code, LGPL or LGPL-compatible for the supporting library).
-    '';
-    license     = licenses.lgpl2Plus;
-    platforms   = platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gst-plugins-good/${name}.tar.xz";
-    sha256 = "8d7549118a3b7a009ece6bb38a05b66709c551d32d2adfd89eded4d1d7a23944";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig python ];
-
-  buildInputs = [
-    gst-plugins-base orc bzip2
-    libdv libvpx speex flac taglib
-    cairo gdk_pixbuf aalib libcaca
-    libsoup libshout
-  ]
-  ++ libintlOrEmpty
-  ++ optionals stdenv.isLinux [ libv4l libpulseaudio libavc1394 libiec61883 ];
-
-  preFixup = ''
-    mkdir -p "$dev/lib/gstreamer-1.0"
-    mv "$out/lib/gstreamer-1.0/"*.la "$dev/lib/gstreamer-1.0"
-  '';
-
-  LDFLAGS = optionalString stdenv.isDarwin "-lintl";
-}
diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
deleted file mode 100644
index 9b7db6d47324..000000000000
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, file, glibmm, gst_all_1 }:
-
-let
-  ver_maj = "1.4";
-  ver_min = "3";
-in
-stdenv.mkDerivation rec {
-  name = "gstreamermm-${ver_maj}.${ver_min}";
-
-  src = fetchurl {
-    url    = "mirror://gnome/sources/gstreamermm/${ver_maj}/${name}.tar.xz";
-    sha256 = "0bj6and9b26d32bq90l8nx5wqh2ikkh8dm7qwxyxfdvmrzhixhgi";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig file ];
-
-  propagatedBuildInputs = [ glibmm gst_all_1.gst-plugins-base ];
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "C++ interface for GStreamer";
-    homepage = http://gstreamer.freedesktop.org/bindings/cplusplus.html;
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ romildo ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gnonlin/default.nix b/pkgs/development/libraries/gstreamer/legacy/gnonlin/default.nix
deleted file mode 100644
index 777f4a06313b..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gnonlin/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gst_plugins_base, gstreamer }:
-
-stdenv.mkDerivation rec {
-  name = "gnonlin-0.10.17";
-
-  src = fetchurl {
-    urls = [
-      "http://gstreamer.freedesktop.org/src/gnonlin/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "0dc9kvr6i7sh91cyhzlbx2bchwg84rfa4679ccppzjf0y65dv8p4";
-  };
-
-  buildInputs = [ gst_plugins_base gstreamer pkgconfig ];
-
-  meta = {
-    homepage = "http://gstreamer.freedesktop.org/modules/gnonlin.html";
-    description = "Gstreamer Non-Linear Multimedia Editing Plugins";
-    license = stdenv.lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-ffmpeg/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-ffmpeg/default.nix
deleted file mode 100644
index 89b6e73e6b6d..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-ffmpeg/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, gst_plugins_base, bzip2, yasm, orc
-, useInternalFfmpeg ? false, ffmpeg ? null }:
-
-stdenv.mkDerivation rec {
-  name = "gst-ffmpeg-0.10.13";
-
-  src = fetchurl {
-    urls = [
-      "http://gstreamer.freedesktop.org/src/gst-ffmpeg/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "0qmvgwcfybci78sd73mhvm4bsb7l0xsk9yljrgik80g011ds1z3n";
-  };
-
-  # Upstream strongly recommends against using --with-system-ffmpeg,
-  # but we do it anyway because we're so hardcore (and we don't want
-  # multiple copies of ffmpeg).
-  configureFlags = stdenv.lib.optionalString (!useInternalFfmpeg) "--with-system-ffmpeg";
-
-  buildInputs =
-    [ pkgconfig bzip2 gst_plugins_base orc ]
-    ++ (if useInternalFfmpeg then [ yasm ] else [ ffmpeg ]);
-
-  meta = {
-    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
-    description = "GStreamer's plug-in using FFmpeg";
-    license = stdenv.lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-bad/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-bad/default.nix
deleted file mode 100644
index 988d1bba258a..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-bad/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, glib, gstreamer, gst_plugins_base
-, libdvdnav, libdvdread, orc }:
-
-stdenv.mkDerivation rec {
-  name = "gst-plugins-bad-0.10.23";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-plugins-bad/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "148lw51dm6pgw8vc6v0fpvm7p233wr11nspdzmvq7bjp2cd7vbhf";
-  };
-
-  buildInputs =
-    [ pkgconfig glib gstreamer gst_plugins_base libdvdnav libdvdread orc ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "‘Bad’ (potentially low quality) plug-ins for GStreamer";
-
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix
deleted file mode 100644
index eb55ae874e5a..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, python, gstreamer, xorg, alsaLib, cdparanoia
-, libogg, libtheora, libvorbis, freetype, pango, liboil, glib, cairo, orc
-, libintlOrEmpty
-, # Whether to build no plugins that have external dependencies
-  # (except the ALSA plugin).
-  minimalDeps ? false
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-plugins-base-0.10.36";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-plugins-base/${name}.tar.xz"
-      "mirror://gentoo/distfiles/${name}.tar.xz"
-      ];
-    sha256 = "0jp6hjlra98cnkal4n6bdmr577q8mcyp3c08s3a02c4hjhw5rr0z";
-  };
-
-  patchPhase = ''
-    sed -i 's@/bin/echo@echo@g' configure
-    sed -i -e 's/^   /\t/' docs/{libs,plugins}/Makefile.in
-
-    patch -p1 < ${./gcc-4.9.patch}
-  '';
-
-  # TODO : v4l, libvisual
-  buildInputs =
-    [ pkgconfig glib cairo orc ]
-    # can't build alsaLib on darwin
-    ++ stdenv.lib.optional (!stdenv.isDarwin) alsaLib
-    ++ stdenv.lib.optionals (!minimalDeps)
-      [ xorg.xlibsWrapper xorg.libXv libogg libtheora libvorbis freetype pango
-        liboil ]
-    # can't build cdparanoia on darwin
-    ++ stdenv.lib.optional (!minimalDeps && !stdenv.isDarwin) cdparanoia
-    ++ libintlOrEmpty;
-
-  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
-
-  propagatedBuildInputs = [ gstreamer ];
-
-  postInstall = "rm -rf $out/share/gtk-doc";
-
-  meta = with stdenv.lib; {
-    homepage    = http://gstreamer.freedesktop.org;
-    description = "Base plug-ins for GStreamer";
-    license     = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/gcc-4.9.patch b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/gcc-4.9.patch
deleted file mode 100644
index fd9f6ea240d2..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/gcc-4.9.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-https://bugzilla.gnome.org/show_bug.cgi?id=670690
-
-From 9bd5a7ae5435469c3557a3d70e762791cb3dc5c7 Mon Sep 17 00:00:00 2001
-From: Antoine Jacoutot <ajacoutot@gnome.org>
-Date: Mon, 20 Jan 2014 15:44:09 +0100
-Subject: [PATCH] audioresample: fix build on BSD
-
-On i386, EMMINTRIN is defined but not usable without sse so check for
-__SSE__ and __SSE2__ as well.
-
-https://bugzilla.gnome.org/show_bug.cgi?id=670690
----
- gst/audioresample/resample.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/gst/audioresample/resample.c b/gst/audioresample/resample.c
-index 98d006c..481fa01 100644
---- a/gst/audioresample/resample.c
-+++ b/gst/audioresample/resample.c
-@@ -77,13 +77,13 @@
- #define EXPORT G_GNUC_INTERNAL
- 
- #ifdef _USE_SSE
--#ifndef HAVE_XMMINTRIN_H
-+#if !defined(__SSE__) || !defined(HAVE_XMMINTRIN_H)
- #undef _USE_SSE
- #endif
- #endif
- 
- #ifdef _USE_SSE2
--#ifndef HAVE_EMMINTRIN_H
-+#if !defined(__SSE2__) || !defined(HAVE_XMMINTRIN_H)
- #undef _USE_SSE2
- #endif
- #endif
--- 
-1.8.5.3
-
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
deleted file mode 100644
index 191c1f6b0f2c..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, gst_plugins_base, aalib, cairo
-, flac, libjpeg, zlib, speex, libpng, libdv, libcaca, libvpx
-, libiec61883, libavc1394, taglib, libpulseaudio, gdk_pixbuf, orc
-, glib, gstreamer, bzip2, libsoup, libshout, ncurses, libintlOrEmpty
-, # Whether to build no plugins that have external dependencies
-  # (except the PulseAudio plugin).
-  minimalDeps ? false
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-plugins-good-0.10.31";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-plugins-good/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "1ijswgcrdp243mfsyza31fpzq6plz40p4b83vkr2x4x7807889vy";
-  };
-
-  patches = [ ./v4l.patch ./linux-headers-3.9.patch ];
-
-  configureFlags = "--enable-experimental --disable-oss";
-
-  buildInputs =
-    [ pkgconfig glib gstreamer gst_plugins_base ]
-    ++ stdenv.lib.optional stdenv.isLinux [ libpulseaudio ]
-    ++ libintlOrEmpty
-    ++ stdenv.lib.optionals (!minimalDeps)
-      [ aalib libcaca cairo libdv flac libjpeg libpng speex
-        taglib bzip2 libvpx gdk_pixbuf orc libsoup libshout ];
-
-  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    substituteInPlace $out/lib/gstreamer-0.10/libgstaasink.la \
-      --replace "${ncurses.dev}/lib" "${ncurses.out}/lib"
-  '';
-
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "`Good' plug-ins for GStreamer";
-
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.unix;
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/linux-headers-3.9.patch b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/linux-headers-3.9.patch
deleted file mode 100644
index f13d3a166714..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/linux-headers-3.9.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/media-plugins/gst-plugins-v4l2/files/gst-plugins-v4l2-0.10.31-linux-headers-3.9.patch
-
-From 8e633d2059cb835448021cf79becb487aff10975 Mon Sep 17 00:00:00 2001
-From: Bastien Nocera <hadess@hadess.net>
-Date: Mon, 18 Mar 2013 14:59:35 +0000
-Subject: v4l2: fix compilation against newer kernel headers as on FC19
-
----
-diff --git a/sys/v4l2/v4l2_calls.c b/sys/v4l2/v4l2_calls.c
-index 07d390a..4c10f4f 100644
---- a/sys/v4l2/v4l2_calls.c
-+++ b/sys/v4l2/v4l2_calls.c
-@@ -291,8 +291,12 @@ gst_v4l2_fill_lists (GstV4l2Object * v4l2object)
-         break;
-       case V4L2_CID_HFLIP:
-       case V4L2_CID_VFLIP:
-+#ifndef V4L2_CID_PAN_RESET
-       case V4L2_CID_HCENTER:
-+#endif
-+#ifndef V4L2_CID_TILT_RESET
-       case V4L2_CID_VCENTER:
-+#endif
- #ifdef V4L2_CID_PAN_RESET
-       case V4L2_CID_PAN_RESET:
- #endif
---
-cgit v0.9.0.2-2-gbebe
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/v4l.patch b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/v4l.patch
deleted file mode 100644
index 22cff574134f..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/v4l.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -ru -x '*~' gst-plugins-good-0.10.31-orig/sys/v4l2/gstv4l2bufferpool.c gst-plugins-good-0.10.31/sys/v4l2/gstv4l2bufferpool.c
---- gst-plugins-good-0.10.31-orig/sys/v4l2/gstv4l2bufferpool.c	2011-12-30 14:59:13.000000000 +0100
-+++ gst-plugins-good-0.10.31/sys/v4l2/gstv4l2bufferpool.c	2013-01-28 17:41:25.549523708 +0100
-@@ -181,7 +181,6 @@
-     GST_LOG_OBJECT (pool->v4l2elem, "  MMAP offset:  %u",
-         ret->vbuffer.m.offset);
-   GST_LOG_OBJECT (pool->v4l2elem, "  length:    %u", ret->vbuffer.length);
--  GST_LOG_OBJECT (pool->v4l2elem, "  input:     %u", ret->vbuffer.input);
- 
-   data = (guint8 *) v4l2_mmap (0, ret->vbuffer.length,
-       PROT_READ | PROT_WRITE, MAP_SHARED, pool->video_fd,
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-ugly/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-ugly/default.nix
deleted file mode 100644
index 8e4e662dc3b3..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-ugly/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, glib, gstreamer, gst_plugins_base
-, libmad, libdvdread, libmpeg2, libcdio, a52dec, x264, orc, lame, libintlOrEmpty }:
-
-stdenv.mkDerivation rec {
-  name = "gst-plugins-ugly-0.10.19";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "1w4d5iz9ffvh43l261zdp997i6s2iwd61lflf755s3sw4xch1a8w";
-  };
-
-  buildInputs =
-    [ pkgconfig glib gstreamer gst_plugins_base libmad libdvdread a52dec x264 orc lame ] ++ libintlOrEmpty;
-
-  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "‘Ugly’ (potentially patent-encumbered) plug-ins for GStreamer";
-
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.unix;
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-python/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-python/default.nix
deleted file mode 100644
index 889f55e50006..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-python/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, python, gstreamer
-, gst_plugins_base, pygobject
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-python-0.10.22";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-python/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "0y1i4n5m1diljqr9dsq12anwazrhbs70jziich47gkdwllcza9lg";
-  };
-
-  # Need to disable the testFake test case due to bug in pygobject.
-  # See https://bugzilla.gnome.org/show_bug.cgi?id=692479
-  patches = [ ./disable-testFake.patch ];
-
-  buildInputs =
-    [ pkgconfig gst_plugins_base pygobject ]
-    ;
-
-  propagatedBuildInputs = [ gstreamer python ];
-
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "Python bindings for GStreamer";
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-python/disable-testFake.patch b/pkgs/development/libraries/gstreamer/legacy/gst-python/disable-testFake.patch
deleted file mode 100644
index d0c9960e5d22..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gst-python/disable-testFake.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff -Nurp gst-python-0.10.22.orig/testsuite/test_bin.py gst-python-0.10.22/testsuite/test_bin.py
---- gst-python-0.10.22.orig/testsuite/test_bin.py	2014-10-29 18:58:00.921827721 +0100
-+++ gst-python-0.10.22/testsuite/test_bin.py	2014-10-29 19:00:32.019353092 +0100
-@@ -131,52 +131,6 @@ class BinAddRemove(TestCase):
-         self.assertRaises(gst.AddError, self.bin.add, src, sink)
-         self.bin.remove(src, sink)
-         self.assertRaises(gst.RemoveError, self.bin.remove, src, sink)
--
--class Preroll(TestCase):
--    def setUp(self):
--        TestCase.setUp(self)
--        self.bin = gst.Bin('bin')
--
--    def tearDown(self):
--        # FIXME: wait for state change thread to settle down
--        while self.bin.__gstrefcount__ > 1:
--            time.sleep(0.1)
--        self.assertEquals(self.bin.__gstrefcount__, 1)
--        del self.bin
--        TestCase.tearDown(self)
--
--    def testFake(self):
--        src = gst.element_factory_make('fakesrc')
--        sink = gst.element_factory_make('fakesink')
--        self.bin.add(src)
--
--        # bin will go to paused, src pad task will start and error out
--        self.bin.set_state(gst.STATE_PAUSED)
--        ret = self.bin.get_state()
--        self.assertEquals(ret[0], gst.STATE_CHANGE_SUCCESS)
--        self.assertEquals(ret[1], gst.STATE_PAUSED)
--        self.assertEquals(ret[2], gst.STATE_VOID_PENDING)
--
--        # adding the sink will cause the bin to go in preroll mode
--        gst.debug('adding sink and setting to PAUSED, should cause preroll')
--        self.bin.add(sink)
--        sink.set_state(gst.STATE_PAUSED)
--        ret = self.bin.get_state(timeout=0)
--        self.assertEquals(ret[0], gst.STATE_CHANGE_ASYNC)
--        self.assertEquals(ret[1], gst.STATE_PAUSED)
--        self.assertEquals(ret[2], gst.STATE_PAUSED)
--
--        # to actually complete preroll, we need to link and re-enable fakesrc
--        src.set_state(gst.STATE_READY)
--        src.link(sink)
--        src.set_state(gst.STATE_PAUSED)
--        ret = self.bin.get_state()
--        self.assertEquals(ret[0], gst.STATE_CHANGE_SUCCESS)
--        self.assertEquals(ret[1], gst.STATE_PAUSED)
--        self.assertEquals(ret[2], gst.STATE_VOID_PENDING)
--
--        self.bin.set_state(gst.STATE_NULL)
--        self.bin.get_state()
-  
- class ConstructorTest(TestCase):
-     def testGood(self):
diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamer/darwin.patch b/pkgs/development/libraries/gstreamer/legacy/gstreamer/darwin.patch
deleted file mode 100644
index 67dfc34434db..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gstreamer/darwin.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/gst/gstdatetime.c b/gst/gstdatetime.c
-index 60f709f..cdc7e75 100644
---- a/gst/gstdatetime.c
-+++ b/gst/gstdatetime.c
-@@ -21,8 +21,8 @@
- #include "config.h"
- #endif
- 
--#include "glib-compat-private.h"
- #include "gst_private.h"
-+#include "glib-compat-private.h"
- #include "gstdatetime.h"
- #include <glib.h>
- #include <math.h>
diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix
deleted file mode 100644
index 07b846f35b42..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ fetchurl, stdenv, perl, bison, flex, pkgconfig, glib, libxml2, libintlOrEmpty }:
-
-stdenv.mkDerivation rec {
-  name = "gstreamer-0.10.36";
-
-  src = fetchurl {
-    urls =
-      [ "${meta.homepage}/src/gstreamer/${name}.tar.xz"
-        "mirror://gentoo/distfiles/${name}.tar.xz"
-      ];
-    sha256 = "1nkid1n2l3rrlmq5qrf5yy06grrkwjh3yxl5g0w58w0pih8allci";
-  };
-
-  buildInputs = [ perl bison flex pkgconfig ];
-  propagatedBuildInputs = [ glib libxml2 ] ++ libintlOrEmpty;
-
-  patchPhase = ''
-    sed -i -e 's/^   /\t/' docs/gst/Makefile.in docs/libs/Makefile.in docs/plugins/Makefile.in
-  ''
-  + stdenv.lib.optionalString stdenv.isDarwin ''
-    # Applying this patch manually to avoid a rebuild on Linux. Feel free to refactor later
-    # See https://trac.macports.org/ticket/40783 for explanation of patch
-    patch -p1 < ${./darwin.patch}
-  '';
-
-  configureFlags = ''
-    --disable-examples --enable-failing-tests --localstatedir=/var --disable-gtk-doc --disable-docbook
-  '';
-
-  postInstall = ''
-    # Hm, apparently --disable-gtk-doc is ignored...
-    rm -rf $out/share/gtk-doc
-
-    paxmark m $out/bin/gst-launch* $out/libexec/gstreamer-*/gst-plugin-scanner
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "Library for constructing graphs of media-handling components";
-
-    longDescription = ''
-      GStreamer is a library for constructing graphs of media-handling
-      components.  The applications it supports range from simple
-      Ogg/Vorbis playback, audio/video streaming to complex audio
-      (mixing) and video (non-linear editing) processing.
-
-      Applications can take advantage of advances in codec and filter
-      technology transparently.  Developers can add new codecs and
-      filters by writing a simple plugin with a clean, generic
-      interface.
-    '';
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh b/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
deleted file mode 100644
index e89aeda5bc1c..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-addGstreamerLibPath () {
-    if test -d "$1/lib/gstreamer-0.10"
-    then
-        export GST_PLUGIN_SYSTEM_PATH="${GST_PLUGIN_SYSTEM_PATH}${GST_PLUGIN_SYSTEM_PATH:+:}$1/lib/gstreamer-0.10"
-    fi
-}
-
-envHooks+=(addGstreamerLibPath)
diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/legacy/gstreamermm/default.nix
deleted file mode 100644
index ce6ae9318363..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/gstreamermm/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, glibmm, gstreamer, gst_plugins_base, libsigcxx, libxmlxx, pkgconfig }:
-
-let
-  ver_maj = "0.10";
-  ver_min = "11";
-in
-stdenv.mkDerivation rec {
-  name = "gstreamermm-${ver_maj}.${ver_min}";
-
-  src = fetchurl {
-    url    = "mirror://gnome/sources/gstreamermm/${ver_maj}/gstreamermm-${ver_maj}.${ver_min}.tar.xz";
-    sha256 = "12b5f377363594a69cb79f2f5cd0a8b1813ca6553680c3216e6354cfd682ebc6";
-  };
- 
-  doCheck = false; # Tests require pulseaudio in /homeless-shelter
-
-  propagatedBuildInputs = [
-    glibmm gstreamer gst_plugins_base libsigcxx libxmlxx
-  ];
-
-  nativeBuildInputs = [ pkgconfig ];
-
-  meta = with stdenv.lib; {
-    description = "C++ bindings for the GStreamer streaming multimedia library";
-    homepage = http://www.gtkmm.org/;
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ plcplc ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/boost1.48.patch b/pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/boost1.48.patch
deleted file mode 100644
index c48eec68a640..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/boost1.48.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-Description: Work around moc limitations
- Some parts of Boost, introduced in Boost 1.48 are not
- understood by the limited C++ parser of moc.  This
- patch defines header guards that prevent the troublesome boost
- headers from being processed.
-Bug-Debian: #653796
-Author: Tobias Frost <tobi@coldtobi.de>
-Reviewed-By: Steve Robbins <smr@debian.org>
-
---- a/src/QGlib/connect.h
-+++ b/src/QGlib/connect.h
-@@ -19,6 +19,11 @@
- #ifndef QGLIB_CONNECT_H
- #define QGLIB_CONNECT_H
- 
-+#ifdef Q_MOC_RUN
-+#define BOOST_TT_HAS_OPERATOR_HPP_INCLUDED
-+#endif
-+
-+
- #include "global.h"
- #include "quark.h"
- #include <QtCore/QObject>
---- a/src/QGst/bin.h
-+++ b/src/QGst/bin.h
-@@ -19,6 +19,10 @@
- #ifndef QGST_BIN_H
- #define QGST_BIN_H
- 
-+#ifdef Q_MOC_RUN
-+#define BOOST_TT_HAS_OPERATOR_HPP_INCLUDED
-+#endif
-+
- #include "element.h"
- #include "childproxy.h"
- 
---- a/src/QGst/Ui/videowidget.h
-+++ b/src/QGst/Ui/videowidget.h
-@@ -19,6 +19,10 @@
- #ifndef QGST_UI_VIDEOWIDGET_H
- #define QGST_UI_VIDEOWIDGET_H
- 
-+#ifdef Q_MOC_RUN
-+#define BOOST_TT_HAS_OPERATOR_HPP_INCLUDED
-+#endif
-+
- #include "global.h"
- #include "../element.h"
- #include <QtGui/QWidget>
diff --git a/pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/default.nix b/pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/default.nix
deleted file mode 100644
index c0cab607062d..000000000000
--- a/pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, fetchurl, gstreamer, gst_plugins_base, boost, glib, qt4, cmake
-, automoc4, flex, bison, pkgconfig }:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-0.10.3";
-  pname = "qt-gstreamer";
-
-  src = fetchurl {
-    url = "http://gstreamer.freedesktop.org/src/${pname}/${name}.tar.bz2";
-    sha256 = "1pqg9sxzk8sdrf7pazb5v21hasqai9i4l203gbdqz29w2ll1ybsl";
-  };
-
-  buildInputs = [ gstreamer gst_plugins_base glib qt4 ];
-  propagatedBuildInputs = [ boost ];
-  nativeBuildInputs = [ cmake automoc4 flex bison pkgconfig ];
-
-  cmakeFlags = "-DUSE_QT_PLUGIN_DIR=OFF -DUSE_GST_PLUGIN_DIR=OFF";
-
-  patches = [ ./boost1.48.patch ];
-}
diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
deleted file mode 100644
index 312a8a1d394f..000000000000
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python, yasm
-, gst-plugins-base, orc, bzip2
-, withSystemLibav ? true, libav ? null
-}:
-
-# Note that since gst-libav-1.6, libav is actually ffmpeg. See
-# http://gstreamer.freedesktop.org/releases/1.6/ for more info.
-
-assert withSystemLibav -> libav != null;
-
-stdenv.mkDerivation rec {
-  name = "gst-libav-1.8.2";
-
-  meta = {
-    homepage = "http://gstreamer.freedesktop.org";
-    license = stdenv.lib.licenses.lgpl2Plus;
-    platforms = stdenv.lib.platforms.linux;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gst-libav/${name}.tar.xz";
-    sha256 = "b5f3c7a27b39b5f5c2f0bfd546b0c655020faf6b38d27b64b346c43e5ebf687a";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  configureFlags = stdenv.lib.optionalString withSystemLibav
-    "--with-system-libav";
-
-  nativeBuildInputs = with stdenv.lib;
-    [ pkgconfig python ]
-    ++ optional (!withSystemLibav) yasm
-    ;
-
-  buildInputs = with stdenv.lib;
-    [ gst-plugins-base orc bzip2 ]
-    ++ optional withSystemLibav libav
-    ;
-}
diff --git a/pkgs/development/libraries/gstreamer/python/default.nix b/pkgs/development/libraries/gstreamer/python/default.nix
deleted file mode 100644
index 53e094f7ce75..000000000000
--- a/pkgs/development/libraries/gstreamer/python/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ fetchurl, stdenv, pkgconfig, python
-, gst-plugins-base, pygobject3
-, ncurses
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-python-1.8.2";
-
-  src = fetchurl {
-    urls = [
-      "${meta.homepage}/src/gst-python/${name}.tar.xz"
-      "mirror://gentoo/distfiles/${name}.tar.xz"
-      ];
-    sha256 = "15sdfa6lq5pswvi09vk51cs30yf8wr2rlm9myhb4q0c2jhiial2g";
-  };
-
-  patches = [ ./different-path-with-pygobject.patch ];
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig python ];
-
-  # XXX: in the Libs.private field of python3.pc
-  buildInputs = [ ncurses ];
-
-  preConfigure = ''
-    export configureFlags="$configureFlags --with-pygi-overrides-dir=$out/lib/${python.libPrefix}/site-packages/gi/overrides"
-  '';
-
-  propagatedBuildInputs = [ gst-plugins-base pygobject3 ];
-
-  meta = {
-    homepage = http://gstreamer.freedesktop.org;
-
-    description = "Python bindings for GStreamer";
-
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/python/different-path-with-pygobject.patch b/pkgs/development/libraries/gstreamer/python/different-path-with-pygobject.patch
deleted file mode 100644
index 7326b3630f70..000000000000
--- a/pkgs/development/libraries/gstreamer/python/different-path-with-pygobject.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff -Nru gst-python-1.2.0-orig/gi/overrides/Makefile.in gst-python-1.2.0/gi/overrides/Makefile.in
---- gst-python-1.2.0-orig/gi/overrides/Makefile.in	2014-03-22 21:47:56.235364405 +0800
-+++ gst-python-1.2.0/gi/overrides/Makefile.in	2014-03-22 21:48:28.737958066 +0800
-@@ -356,7 +356,7 @@
- 
- # We install everything in the gi/overrides folder
- pygioverridesdir = $(PYGI_OVERRIDES_DIR)
--pygioverrides_PYTHON = Gst.py GstPbutils.py
-+pygioverrides_PYTHON = Gst.py GstPbutils.py __init__.py
- pygioverridesexecdir = $(PYGI_OVERRIDES_DIR)
- EXTRA_DIST = Gst.py
- INCLUDES = $(PYTHON_INCLUDES)
-diff -Nru gst-python-1.2.0-orig/gi/overrides/__init__.py gst-python-1.2.0/gi/overrides/__init__.py
---- gst-python-1.2.0-orig/gi/overrides/__init__.py	1970-01-01 08:00:00.000000000 +0800
-+++ gst-python-1.2.0/gi/overrides/__init__.py	2014-03-22 21:48:15.442124287 +0800
-@@ -0,0 +1,4 @@
-+from pkgutil import extend_path
-+
-+__path__ = extend_path(__path__, __name__)
-+print(__path__, __name__)
diff --git a/pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix b/pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix
deleted file mode 100644
index 675fdf322e87..000000000000
--- a/pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, fetchpatch, gst_all_1, boost, glib, qt4, cmake
-, automoc4, flex, bison, pkgconfig }:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-1.2.0";
-  pname = "qt-gstreamer";
-
-  src = fetchurl {
-    url = "http://gstreamer.freedesktop.org/src/${pname}/${name}.tar.xz";
-    sha256 = "9f3b492b74cad9be918e4c4db96df48dab9c012f2ae5667f438b64a4d92e8fd4";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://cgit.freedesktop.org/gstreamer/qt-gstreamer/patch/?id=e2ca8094aa8d0eac1c3a98df66fe94ce0c754088";
-      sha256 = "1qps0nlc26d74wk8h96xl5s3d9qrdx6c0ph0zpl1dnc691lgyf6s";
-    })
-  ];
-
-  outputs = [ "dev" "out" ];
-
-  buildInputs = [ gst_all_1.gstreamer gst_all_1.gst-plugins-base glib qt4 ];
-  propagatedBuildInputs = [ boost ];
-  nativeBuildInputs = [ cmake automoc4 flex bison pkgconfig ];
-
-  cmakeFlags = "-DUSE_QT_PLUGIN_DIR=OFF -DUSE_GST_PLUGIN_DIR=OFF";
-
-  meta = {
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
deleted file mode 100644
index 65490c7db244..000000000000
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python
-, gst-plugins-base, orc
-, a52dec, libcdio, libdvdread
-, lame, libmad, libmpeg2, x264, libintlOrEmpty
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-plugins-ugly-1.8.2";
-
-  meta = with stdenv.lib; {
-    description = "Gstreamer Ugly Plugins";
-    homepage    = "http://gstreamer.freedesktop.org";
-    longDescription = ''
-      a set of plug-ins that have good quality and correct functionality,
-      but distributing them might pose problems.  The license on either
-      the plug-ins or the supporting libraries might not be how we'd
-      like. The code might be widely known to present patent problems.
-    '';
-    license     = licenses.lgpl2Plus;
-    platforms   = platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.xz";
-    sha256 = "9c5b33a2a98fc1d6d6c99a1b536b1fb2de45f53cc8bf8ab85a8b8141fed1a8ac";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [ pkgconfig python ];
-
-  buildInputs = [
-    gst-plugins-base orc
-    a52dec libcdio libdvdread
-    lame libmad libmpeg2 x264
-  ] ++ libintlOrEmpty;
-
-  NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
-}
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
deleted file mode 100644
index 18394193706a..000000000000
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gst-plugins-base, bzip2, libva, wayland
-, libdrm, udev, xorg, mesa, yasm, gstreamer, gst-plugins-bad, nasm
-, libvpx
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-vaapi-${version}";
-  version = "0.7.0";
-
-  src = fetchurl {
-    url = "${meta.homepage}/software/vaapi/releases/gstreamer-vaapi/gstreamer-vaapi-${version}.tar.bz2";
-    sha256 = "14jal2g5mf8r59w8420ixl3kg50vcmy56446ncwd0xrizd6yms5b";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = with stdenv.lib; [ pkgconfig bzip2 ];
-
-  buildInputs = [
-    gstreamer gst-plugins-base gst-plugins-bad libva wayland libdrm udev
-    xorg.libX11 xorg.libXext xorg.libXv xorg.libXrandr xorg.libSM xorg.libICE mesa nasm libvpx
-  ];
-
-  preConfigure = "
-    export GST_PLUGIN_PATH_1_0=$out/lib/gstreamer-1.0
-    mkdir -p $GST_PLUGIN_PATH_1_0
-    ";
-  configureFlags = "--disable-builtin-libvpx --with-gstreamer-api=1.0";
-
-  meta = {
-    homepage = "http://www.freedesktop.org";
-    license = stdenv.lib.licenses.lgpl21Plus;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/validate/default.nix b/pkgs/development/libraries/gstreamer/validate/default.nix
deleted file mode 100644
index a837a94eac7a..000000000000
--- a/pkgs/development/libraries/gstreamer/validate/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gstreamer, gst-plugins-base
-, python, gobjectIntrospection
-}:
-
-stdenv.mkDerivation rec {
-  name = "gst-validate-1.8.2";
-
-  meta = {
-    description = "Integration testing infrastructure for the GStreamer framework";
-    homepage = "http://gstreamer.freedesktop.org";
-    license = stdenv.lib.licenses.lgpl2Plus;
-    platforms = stdenv.lib.platforms.unix;
-  };
-
-  src = fetchurl {
-    url = "${meta.homepage}/src/gst-validate/${name}.tar.xz";
-    sha256 = "33c5b585c5ca1659fe6c09fdf02e45d8132c0d386b405bf527b14ab481a0bafe";
-  };
-
-  outputs = [ "dev" "out" ];
-
-  nativeBuildInputs = [
-    pkgconfig gobjectIntrospection
-  ];
-
-  buildInputs = [
-    python
-  ];
-
-  propagatedBuildInputs = [ gstreamer gst-plugins-base ];
-
-  enableParallelBuilding = true;
-}
-
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 65d45923e5a5..9c91f6f59fe2 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -3,7 +3,7 @@
 , libXfixes, libXrandr, libSM, freetype, fontconfig, zlib, libjpeg, libpng
 , libmng, which, mesaSupported, mesa, mesa_glu, openssl, dbus, cups, pkgconfig
 , libtiff, glib, icu, mysql, postgresql, sqlite, perl, coreutils, libXi
-, buildMultimedia ? stdenv.isLinux, alsaLib, gstreamer, gst_plugins_base
+, buildMultimedia ? stdenv.isLinux, alsaLib, gst_all
 , buildWebkit ? stdenv.isLinux
 , flashplayerFix ? false, gdk_pixbuf
 , gtkStyle ? false, libgnomeui, gtk, GConf, gnome_vfs
@@ -124,7 +124,7 @@ stdenv.mkDerivation rec {
         # Qt doesn't directly need GLU (just GL), but many apps use, it's small and doesn't remain a runtime-dep if not used
     ++ optional mesaSupported mesa_glu
     ++ optional ((buildWebkit || buildMultimedia) && stdenv.isLinux ) alsaLib
-    ++ optionals (buildWebkit || buildMultimedia) [ gstreamer gst_plugins_base ];
+    ++ optionals (buildWebkit || buildMultimedia) (with gst_all; [ gstreamer gst_plugins_base ]);
 
   # The following libraries are only used in plugins
   buildInputs =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a90d1b53054..691646ae7053 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7403,48 +7403,23 @@ in
 
   grib-api = callPackage ../development/libraries/grib-api { };
 
-  gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
-    callPackage = pkgs.newScope (pkgs // { libav = pkgs.ffmpeg; });
-  });
-
-  gst_all = {
-    inherit (pkgs) gstreamer gnonlin gst_python qt_gstreamer;
-    gstPluginsBase = pkgs.gst_plugins_base;
-    gstPluginsBad = pkgs.gst_plugins_bad;
-    gstPluginsGood = pkgs.gst_plugins_good;
-    gstPluginsUgly = pkgs.gst_plugins_ugly;
-    gstFfmpeg = pkgs.gst_ffmpeg;
-
-    # aliases with the dashed naming, same as in gst_all_1
-    gst-plugins-base = pkgs.gst_plugins_base;
-    gst-plugins-bad = pkgs.gst_plugins_bad;
-    gst-plugins-good = pkgs.gst_plugins_good;
-    gst-plugins-ugly = pkgs.gst_plugins_ugly;
-    gst-ffmpeg = pkgs.gst_ffmpeg;
-    gst-python = pkgs.gst_python;
-  };
-
-  gstreamer = callPackage ../development/libraries/gstreamer/legacy/gstreamer {
-    bison = bison2;
-  };
-
-  gst_plugins_base = callPackage ../development/libraries/gstreamer/legacy/gst-plugins-base {};
-
-  gst_plugins_good = callPackage ../development/libraries/gstreamer/legacy/gst-plugins-good {};
-
-  gst_plugins_bad = callPackage ../development/libraries/gstreamer/legacy/gst-plugins-bad {};
-
-  gst_plugins_ugly = callPackage ../development/libraries/gstreamer/legacy/gst-plugins-ugly {};
-
-  gst_ffmpeg = callPackage ../development/libraries/gstreamer/legacy/gst-ffmpeg {
-    ffmpeg = ffmpeg_0;
-  };
-
-  gst_python = callPackage ../development/libraries/gstreamer/legacy/gst-python {};
-
-  gstreamermm = callPackage ../development/libraries/gstreamer/legacy/gstreamermm { };
+  gst_all_1 = recurseIntoAttrs(
+    callPackage ../development/libraries/gstreamer/1.8 { }
+  );
+  gst_all_0 = recurseIntoAttrs(
+    callPackage ../development/libraries/gstreamer/0.10 { }
+  );
+  gst_all = gst_all_0;
+
+  inherit (gst_all)
+    gstreamer gstreamermm gnonlin
+    gst_plugins_base gst_plugins_good gst_plugins_bad gst_plugins_ugly
+    gst_ffmpeg
+    gst_python
+    qt_gstreamer
+    ;
 
-  gnonlin = callPackage ../development/libraries/gstreamer/legacy/gnonlin {};
+  qt_gstreamer1 = gst_all_1.qt-gstreamer;
 
   gusb = callPackage ../development/libraries/gusb {
     inherit (gnome) gtkdoc;
@@ -7452,10 +7427,6 @@ in
 
   qt-mobility = callPackage ../development/libraries/qt-mobility {};
 
-  qt_gstreamer = callPackage ../development/libraries/gstreamer/legacy/qt-gstreamer {};
-
-  qt_gstreamer1 = callPackage ../development/libraries/gstreamer/qt-gstreamer { boost = boost155;};
-
   gnet = callPackage ../development/libraries/gnet { };
 
   gnu-efi = callPackage ../development/libraries/gnu-efi { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a103af4015a..c8681032801e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6610,8 +6610,8 @@ in modules // {
     };
   };
 
-  gst-python = callPackage ../development/libraries/gstreamer/python {
-    gst-plugins-base = pkgs.gst_all_1.gst-plugins-base;
+  gst-python = pkgs.gst_all_1.gst-python.override {
+    inherit python;
   };
 
   gtimelog = buildPythonPackage rec {
