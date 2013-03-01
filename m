From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] gst_python goes away. Create modules for gst-0.10 stuff, and setup phonon to use them.
Date: Fri, 01 Mar 2013 22:42:13 +0000
Message-ID: <350.patch.f14d9e2c42b7@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/f14d9e2c42b7a89554eafd6a195bb34daf33ac1c
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/default.nix    |  2 +-
 pkgs/applications/audio/mopidy/git.nix        |  2 +-
 .../libraries/gstreamer/gst-ffmpeg/0.10.nix   | 33 +++++++++++++
 .../gstreamer/gst-plugins-bad/0.10.nix        | 30 ++++++++++++
 .../gstreamer/gst-plugins-base/0.10.nix       | 46 +++++++++++++++++
 .../gstreamer/gst-plugins-good/0.10.nix       | 38 ++++++++++++++
 .../gstreamer/gst-plugins-ugly/0.10.nix       | 30 ++++++++++++
 .../libraries/gstreamer/gstreamer/0.10.nix    | 49 +++++++++++++++++++
 .../python-modules/pygobject/default.nix      |  3 +-
 pkgs/top-level/all-packages.nix               | 24 ++++++++-
 10 files changed, 252 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/gstreamer/gst-ffmpeg/0.10.nix
 create mode 100644 pkgs/development/libraries/gstreamer/gst-plugins-bad/0.10.nix
 create mode 100644 pkgs/development/libraries/gstreamer/gst-plugins-base/0.10.nix
 create mode 100644 pkgs/development/libraries/gstreamer/gst-plugins-good/0.10.nix
 create mode 100644 pkgs/development/libraries/gstreamer/gst-plugins-ugly/0.10.nix
 create mode 100644 pkgs/development/libraries/gstreamer/gstreamer/0.10.nix

diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index 527473fc636d..4d34c8ccbf5f 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, pythonPackages, pygobject, gst_python
+{ stdenv, fetchgit, pythonPackages, pygobject
 , gst_plugins_good, gst_plugins_base
 }:
 
diff --git a/pkgs/applications/audio/mopidy/git.nix b/pkgs/applications/audio/mopidy/git.nix
index 627253cbba88..26a82002690c 100644
--- a/pkgs/applications/audio/mopidy/git.nix
+++ b/pkgs/applications/audio/mopidy/git.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, pythonPackages, pygobject, gst_python
+{ stdenv, fetchgit, pythonPackages, pygobject
 , gst_plugins_good, gst_plugins_base
 }:
 
diff --git a/pkgs/development/libraries/gstreamer/gst-ffmpeg/0.10.nix b/pkgs/development/libraries/gstreamer/gst-ffmpeg/0.10.nix
new file mode 100644
index 000000000000..3007cd102db3
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gst-ffmpeg/0.10.nix
@@ -0,0 +1,33 @@
+
+# XXX: after gstream-1.0, this package became gst-libav. We're keeping this
+# around for phonon. 
+
+{ fetchurl, stdenv, pkgconfig, gst_plugins_base, bzip2, yasm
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
+    [ pkgconfig bzip2 gst_plugins_base ]
+    ++ (if useInternalFfmpeg then [ yasm ] else [ ffmpeg ]);
+
+  meta = {
+    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
+    description = "GStreamer's plug-in using FFmpeg";
+    license = "GPLv2+";
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-bad/0.10.nix b/pkgs/development/libraries/gstreamer/gst-plugins-bad/0.10.nix
new file mode 100644
index 000000000000..f57a66950155
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-bad/0.10.nix
@@ -0,0 +1,30 @@
+{ fetchurl, stdenv, pkgconfig, glib, gstreamer, gst_plugins_base
+, libdvdnav, libdvdread }:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-bad-0.10.36";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-bad/${name}.tar.xz"
+      "mirror://gentoo/distfiles/${name}.tar.xz"
+      ];
+    sha256 = "0si79dsdx06w6p48v1c5ifbjhq26p4jn8swi18ni8x6j5yd5p3rf";
+  };
+
+  buildInputs =
+    [ pkgconfig glib gstreamer gst_plugins_base libdvdnav libdvdread ];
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
+    license = "LGPLv2+";
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-base/0.10.nix b/pkgs/development/libraries/gstreamer/gst-plugins-base/0.10.nix
new file mode 100644
index 000000000000..2ac325dc2822
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-base/0.10.nix
@@ -0,0 +1,46 @@
+{ fetchurl, stdenv, pkgconfig, python, gstreamer
+, xlibs, alsaLib, cdparanoia, libogg
+, libtheora, libvorbis, freetype, pango
+, liboil, glib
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
+  '';
+
+  # TODO : v4l, libvisual
+  buildInputs =
+    [ pkgconfig glib alsaLib ]
+    ++ stdenv.lib.optionals (!minimalDeps)
+      [ xlibs.xlibs xlibs.libXv cdparanoia libogg libtheora libvorbis
+        freetype pango liboil
+      ];
+
+  propagatedBuildInputs = [ gstreamer ];
+ 
+  postInstall = "rm -rf $out/share/gtk-doc";
+  
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "Base plug-ins for GStreamer";
+
+    license = "LGPLv2+";
+  };
+}
+
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-good/0.10.nix b/pkgs/development/libraries/gstreamer/gst-plugins-good/0.10.nix
new file mode 100644
index 000000000000..2f009754d229
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-good/0.10.nix
@@ -0,0 +1,38 @@
+{ fetchurl, stdenv, pkgconfig, gst_plugins_base, aalib, cairo
+, flac, libjpeg, zlib, speex, libpng, libdv, libcaca
+, libiec61883, libavc1394, taglib, pulseaudio
+, glib, gstreamer, bzip2
+}:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-good-0.10.31";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-good/${name}.tar.xz"
+      "mirror://gentoo/distfiles/${name}.tar.xz"
+      ];
+    sha256 = "0r1b54yixn8v2l1dlwmgpkr0v2a6a21id5njp9vgh58agim47a3p";
+  };
+
+  configureFlags = "--disable-oss";
+
+  buildInputs =
+    [ pkgconfig glib gstreamer gst_plugins_base libavc1394 libiec61883
+      aalib libcaca cairo libdv flac libjpeg libpng pulseaudio speex
+      taglib bzip2
+    ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "`Good' plug-ins for GStreamer";
+
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.linux;
+
+    license = "LGPLv2+";
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-ugly/0.10.nix b/pkgs/development/libraries/gstreamer/gst-plugins-ugly/0.10.nix
new file mode 100644
index 000000000000..e4fdf8e83a9f
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-ugly/0.10.nix
@@ -0,0 +1,30 @@
+{ fetchurl, stdenv, pkgconfig, glib, gstreamer, gst_plugins_base
+, libmad, libdvdread, libmpeg2, libcdio, a52dec }:
+
+stdenv.mkDerivation rec {
+  name = "gst-plugins-ugly-0.10.19";
+
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.xz"
+      "mirror://gentoo/distfiles/${name}.tar.xz"
+      ];
+    sha256 = "0wx8dr3sqfkar106yw6h57jdv2cifwsydkziz9z7wqwjz1gzcd29";
+  };
+
+  buildInputs =
+    [ pkgconfig glib gstreamer gst_plugins_base libmad libdvdread a52dec ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "‘Ugly’ (potentially patent-encumbered) plug-ins for GStreamer";
+
+    maintainers = [stdenv.lib.maintainers.raskin];
+    platforms = stdenv.lib.platforms.linux;
+
+    license = "LGPLv2+";
+  };
+}
diff --git a/pkgs/development/libraries/gstreamer/gstreamer/0.10.nix b/pkgs/development/libraries/gstreamer/gstreamer/0.10.nix
new file mode 100644
index 000000000000..c3499801e697
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/gstreamer/0.10.nix
@@ -0,0 +1,49 @@
+{ fetchurl, stdenv, perl, python, bison, flex, pkgconfig, glib, libxml2 }:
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
+  buildInputs = [ perl python bison flex pkgconfig ];
+  propagatedBuildInputs = [ glib libxml2 ];
+
+  patchPhase = ''
+    sed -i -e 's/^   /\t/' docs/gst/Makefile.in docs/libs/Makefile.in docs/plugins/Makefile.in
+  '';
+
+  configureFlags = ''
+    --disable-examples --enable-failing-tests --localstatedir=/var --disable-gtk-doc --disable-docbook
+  '';
+
+  # Hm, apparently --disable-gtk-doc is ignored...
+  postInstall = "rm -rf $out/share/gtk-doc";
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    homepage = http://gstreamer.freedesktop.org;
+
+    description = "GStreamer, a library for constructing graphs of media-handling components";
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
+    license = "LGPLv2+";
+  };
+}
diff --git a/pkgs/development/python-modules/pygobject/default.nix b/pkgs/development/python-modules/pygobject/default.nix
index 057a724f3fa5..d7d2733e7f07 100644
--- a/pkgs/development/python-modules/pygobject/default.nix
+++ b/pkgs/development/python-modules/pygobject/default.nix
@@ -1,5 +1,4 @@
-{ stdenv, fetchurl, python, pkgconfig, glib, gobjectIntrospection
-, cairo, pycairo, expat }:
+{ stdenv, fetchurl, python, pkgconfig, glib }:
 
 stdenv.mkDerivation rec {
   name = "pygobject-3.0.4";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9bf7712d81c..ee8293cc3c57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3898,16 +3898,35 @@ let
   };
 
   gstreamer = callPackage ../development/libraries/gstreamer/gstreamer {};
+  gstreamer_0_10 = callPackage ../development/libraries/gstreamer/gstreamer/0.10.nix {};
 
   gst_plugins_base = callPackage ../development/libraries/gstreamer/gst-plugins-base {};
+  gst_plugins_base_0_10 = callPackage ../development/libraries/gstreamer/gst-plugins-base/0.10.nix {
+    gstreamer = gstreamer_0_10;
+  };
 
   gst_plugins_good = callPackage ../development/libraries/gstreamer/gst-plugins-good {};
+  gst_plugins_good_0_10 = callPackage ../development/libraries/gstreamer/gst-plugins-good/0.10.nix {
+    gstreamer = gstreamer_0_10;
+    gst_plugins_base = gst_plugins_base_0_10;
+  };
 
   gst_plugins_bad = callPackage ../development/libraries/gstreamer/gst-plugins-bad {};
+  gst_plugins_bad_0_10 = callPackage ../development/libraries/gstreamer/gst-plugins-bad/0.10.nix {
+    gstreamer = gstreamer_0_10;
+    gst_plugins_base = gst_plugins_base_0_10;
+  };
 
   gst_plugins_ugly = callPackage ../development/libraries/gstreamer/gst-plugins-ugly {};
+  gst_plugins_ugly_0_10 = callPackage ../development/libraries/gstreamer/gst-plugins-ugly/0.10.nix {
+    gstreamer = gstreamer_0_10;
+    gst_plugins_base = gst_plugins_base_0_10;
+  };
 
   gst_libav = callPackage ../development/libraries/gstreamer/gst-libav {};
+  gst_ffmpeg_0_10 = callPackage ../development/libraries/gstreamer/gst-ffmpeg/0.10.nix {  # gst_ffmpeg was renamed to gst_libav with gstreamer 1.0
+    gst_plugins_base = gst_plugins_base_0_10;
+  };
 
   gnonlin = callPackage ../development/libraries/gstreamer/gnonlin {};
 
@@ -4793,7 +4812,10 @@ let
 
   phonon = callPackage ../development/libraries/phonon { };
 
-  phonon_backend_gstreamer = callPackage ../development/libraries/phonon-backend-gstreamer { };
+  phonon_backend_gstreamer = callPackage ../development/libraries/phonon-backend-gstreamer { 
+    gstreamer = gstreamer_0_10;
+    gst_plugins_base = gst_plugins_base_0_10;
+  };
 
   phonon_backend_vlc = callPackage ../development/libraries/phonon-backend-vlc { };
 
