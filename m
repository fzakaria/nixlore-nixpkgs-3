From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fonts: clean up package names
Date: Sat, 24 Sep 2016 18:14:23 +0000
Message-ID: <18928.patch.16148170bc40@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928/commits/16148170bc40fc1b5aae3cc9bcec46ff07c8551f
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fonts.nix          |  8 +-
 .../x11/desktop-managers/enlightenment.nix    |  2 +-
 .../services/x11/desktop-managers/gnome3.nix  |  2 +-
 .../services/x11/desktop-managers/kde5.nix    |  2 +-
 pkgs/applications/audio/projectm/default.nix  |  6 +-
 pkgs/applications/audio/setbfree/default.nix  |  6 +-
 .../audio/x42-plugins/default.nix             |  6 +-
 .../browsers/google-chrome/default.nix        |  4 +-
 .../science/logic/hol/default.nix             |  6 +-
 pkgs/applications/video/gnash/default.nix     |  4 +-
 pkgs/applications/video/mplayer/default.nix   |  6 +-
 pkgs/applications/video/mpv/default.nix       |  4 +-
 pkgs/applications/video/vlc/default.nix       |  4 +-
 pkgs/data/fonts/anonymous-pro/default.nix     |  2 +-
 pkgs/data/fonts/noto-fonts/default.nix        |  6 +-
 .../fonts/redhat-liberation-fonts/binary.nix  |  4 +-
 pkgs/data/fonts/unifont_upper/default.nix     |  2 +-
 pkgs/development/compilers/openjdk/8.nix      |  6 +-
 .../interpreters/racket/default.nix           |  4 +-
 .../libraries/fontconfig/default.nix          |  6 +-
 .../libraries/fontconfig/make-fonts-conf.nix  |  4 +-
 pkgs/games/arx-libertatis/default.nix         |  4 +-
 pkgs/games/crawl/default.nix                  |  4 +-
 pkgs/servers/x11/xquartz/default.nix          |  8 +-
 pkgs/top-level/aliases.nix                    | 74 ++++++++++++-------
 pkgs/top-level/all-packages.nix               | 44 ++++++-----
 pkgs/top-level/fonts.nix                      | 53 +++++++------
 pkgs/top-level/python-packages.nix            |  2 +-
 28 files changed, 149 insertions(+), 134 deletions(-)

diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
index 8677d3d74669..6556435c6f6f 100644
--- a/nixos/modules/config/fonts/fonts.nix
+++ b/nixos/modules/config/fonts/fonts.nix
@@ -12,7 +12,7 @@ with lib;
       fonts = mkOption {
         type = types.listOf types.path;
         default = [];
-        example = literalExample "[ pkgs.fonts.dejavu_fonts ]";
+        example = literalExample "[ pkgs.fonts.dejavu ]";
         description = "List of primary font paths.";
       };
 
@@ -35,9 +35,9 @@ with lib;
       [
         pkgs.xorg.fontbhlucidatypewriter100dpi
         pkgs.xorg.fontbhlucidatypewriter75dpi
-        pkgs.fonts.dejavu_fonts
-        pkgs.fonts.freefont_ttf
-        pkgs.fonts.liberation_ttf
+        pkgs.fonts.dejavu
+        pkgs.fonts.freefont-ttf
+        pkgs.fonts.liberation-ttf
         pkgs.xorg.fontbh100dpi
         pkgs.xorg.fontmiscmisc
         pkgs.xorg.fontcursormisc
diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index 84d040d9c254..7cbe09c3e069 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -69,7 +69,7 @@ in
         target = "X11/xkb";
       };
 
-    fonts.fonts = with pkgs.fonts; [ dejavu_fonts ubuntu_font_family ];
+    fonts.fonts = with pkgs.fonts; [ dejavu ubuntu ];
 
     services.udisks2.enable = true;
     services.upower.enable = config.powerManagement.enable;
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index f6eb8b68a286..ac75685518e9 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -125,7 +125,7 @@ in {
     hardware.bluetooth.enable = mkDefault true;
     services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
 
-    fonts.fonts = with pkgs.fonts; [ dejavu_fonts cantarell_fonts ];
+    fonts.fonts = with pkgs.fonts; [ dejavu cantarell ];
 
     services.xserver.desktopManager.session = singleton
       { name = "gnome3";
diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index f89e47244be3..60de787de89a 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -197,7 +197,7 @@ in
           then { GDK_PIXBUF_MODULE_FILE = "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"; }
           else { });
 
-    fonts.fonts = [ (kde5.oxygen-fonts or pkgs.fonts.noto-fonts) ];
+    fonts.fonts = [ (kde5.oxygen-fonts or pkgs.fonts.noto) ];
 
     programs.ssh.askPassword = "${kde5.ksshaskpass.out}/bin/ksshaskpass";
 
diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
index 764ee629dbf6..e8a37ce5497c 100644
--- a/pkgs/applications/audio/projectm/default.nix
+++ b/pkgs/applications/audio/projectm/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, cmake
-, glew, ftgl, ttf_bitstream_vera
+, glew, ftgl, ttf-bitstream-vera
 , withQt ? true, qt4
 , withLibvisual ? false, libvisual, SDL
 , withJack ? false, libjack2
@@ -32,8 +32,8 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkgconfig cmake ];
 
   cmakeFlags = ''
-    -DprojectM_FONT_MENU=${ttf_bitstream_vera}/share/fonts/truetype/VeraMono.ttf
-    -DprojectM_FONT_TITLE=${ttf_bitstream_vera}/share/fonts/truetype/Vera.ttf
+    -DprojectM_FONT_MENU=${ttf-bitstream-vera}/share/fonts/truetype/VeraMono.ttf
+    -DprojectM_FONT_TITLE=${ttf-bitstream-vera}/share/fonts/truetype/Vera.ttf
     -DINCLUDE-PROJECTM-TEST=OFF
     -DINCLUDE-PROJECTM-QT=${if withQt then "ON" else "OFF"}
     -DINCLUDE-PROJECTM-LIBVISUAL=${if withLibvisual then "ON" else "OFF"}
diff --git a/pkgs/applications/audio/setbfree/default.nix b/pkgs/applications/audio/setbfree/default.nix
index 2a534047ae38..40ebbe6e0025 100644
--- a/pkgs/applications/audio/setbfree/default.nix
+++ b/pkgs/applications/audio/setbfree/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, alsaLib, freetype, ftgl, libjack2, libX11, lv2
-, mesa, pkgconfig, ttf_bitstream_vera
+, mesa, pkgconfig, ttf-bitstream-vera
 }:
 
 stdenv.mkDerivation  rec {
@@ -13,13 +13,13 @@ stdenv.mkDerivation  rec {
 
   patchPhase = ''
     sed 's#/usr/local#$(out)#g' -i common.mak
-    sed 's#/usr/share/fonts/truetype/ttf-bitstream-vera#${ttf_bitstream_vera}/share/fonts/truetype#g' \
+    sed 's#/usr/share/fonts/truetype/ttf-bitstream-vera#${ttf-bitstream-vera}/share/fonts/truetype#g' \
       -i b_synth/Makefile
   '';
 
   buildInputs = [
     alsaLib freetype ftgl libjack2 libX11 lv2 mesa pkgconfig
-    ttf_bitstream_vera
+    ttf-bitstream-vera
   ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/audio/x42-plugins/default.nix b/pkgs/applications/audio/x42-plugins/default.nix
index 2c3d4b91f258..390757265372 100644
--- a/pkgs/applications/audio/x42-plugins/default.nix
+++ b/pkgs/applications/audio/x42-plugins/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, fetchgit
-, libltc, libsndfile, libsamplerate, ftgl, freefont_ttf, libjack2
+, libltc, libsndfile, libsamplerate, ftgl, freefont-ttf, libjack2
 , mesa_glu, lv2, mesa, gtk2, cairo, pango, fftwFloat, zita-convolver }:
 
 stdenv.mkDerivation rec {
@@ -12,13 +12,13 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    mesa_glu ftgl freefont_ttf libjack2 libltc libsndfile libsamplerate
+    mesa_glu ftgl freefont-ttf libjack2 libltc libsndfile libsamplerate
     lv2 mesa gtk2 cairo pango fftwFloat pkgconfig  zita-convolver
   ];
 
   makeFlags = [
     "PREFIX=$(out)"
-    "FONTFILE=${freefont_ttf}/share/fonts/truetype/FreeSansBold.ttf"
+    "FONTFILE=${freefont-ttf}/share/fonts/truetype/FreeSansBold.ttf"
     "LIBZITACONVOLVER=${zita-convolver}/include/zita-convolver.h"
   ];
 
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 531c5a7cf3d0..cb8a789f0bb1 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -14,7 +14,7 @@
 
 # Additional dependencies according to other distros.
 ## Ubuntu
-, liberation_ttf, curl, utillinux, xdg_utils, wget
+, liberation-ttf, curl, utillinux, xdg_utils, wget
 ## Arch Linux.
 , flac, harfbuzz, icu, libpng, libopus, snappy, speechd
 ## Gentoo
@@ -47,7 +47,7 @@ let
     dbus_libs gtk2 gdk_pixbuf gcc
     systemd
     libexif
-    liberation_ttf curl utillinux xdg_utils wget
+    liberation-ttf curl utillinux xdg_utils wget
     flac harfbuzz icu libpng opusWithCustomModes snappy speechd
     bzip2 libcap
   ] ++ optional pulseSupport libpulseaudio;
diff --git a/pkgs/applications/science/logic/hol/default.nix b/pkgs/applications/science/logic/hol/default.nix
index 40fb9bfb160b..3937bf418bf3 100644
--- a/pkgs/applications/science/logic/hol/default.nix
+++ b/pkgs/applications/science/logic/hol/default.nix
@@ -1,4 +1,4 @@
-{stdenv, pkgs, fetchurl, graphviz, fontconfig, liberation_ttf,
+{stdenv, pkgs, fetchurl, graphviz, fontconfig, liberation-ttf,
  experimentalKernel ? true}:
 
 let
@@ -27,14 +27,14 @@ stdenv.mkDerivation {
     sha256 = "0x2wxksr305h1lrbklf6p42lp09rbhb4rsh74g0l70sgapyiac9b";
   };
 
-  buildInputs = [polymlEnableShared graphviz fontconfig liberation_ttf];
+  buildInputs = [polymlEnableShared graphviz fontconfig liberation-ttf];
 
   buildCommand = ''
 
     mkdir chroot-fontconfig
     cat ${fontconfig.out}/etc/fonts/fonts.conf > chroot-fontconfig/fonts.conf
     sed -e 's@</fontconfig>@@' -i chroot-fontconfig/fonts.conf
-    echo "<dir>${liberation_ttf}</dir>" >> chroot-fontconfig/fonts.conf
+    echo "<dir>${liberation-ttf}</dir>" >> chroot-fontconfig/fonts.conf
     echo "</fontconfig>" >> chroot-fontconfig/fonts.conf
 
     export FONTCONFIG_FILE=$(pwd)/chroot-fontconfig/fonts.conf
diff --git a/pkgs/applications/video/gnash/default.nix b/pkgs/applications/video/gnash/default.nix
index cf17b66ef480..6a08ddad83fb 100644
--- a/pkgs/applications/video/gnash/default.nix
+++ b/pkgs/applications/video/gnash/default.nix
@@ -4,7 +4,7 @@
 , libogg, libxml2, libjpeg, mesa, libpng, libungif, libtool
 , boost, freetype, agg, dbus, curl, pkgconfig, gettext
 , glib, gtk2, gtkglext, pangox_compat, xlibsWrapper, ming, dejagnu, python, perl
-, freefont_ttf, haxe, swftools
+, freefont-ttf, haxe, swftools
 , lib, makeWrapper
 , xulrunner }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
     # Provide a default font.
     sed -i "configure" \
-        -e 's|/usr/share/fonts/truetype/freefont/|${freefont_ttf}/share/fonts/truetype/|g'
+        -e 's|/usr/share/fonts/truetype/freefont/|${freefont-ttf}/share/fonts/truetype/|g'
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index 43b6f4f36cf2..d5bfe6cc560a 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchpatch, pkgconfig, freetype, yasm
 , aalibSupport ? true, aalib ? null
-, fontconfigSupport ? true, fontconfig ? null, freefont_ttf ? null
+, fontconfigSupport ? true, fontconfig ? null, freefont-ttf ? null
 , fribidiSupport ? true, fribidi ? null
 , x11Support ? true, libX11 ? null, libXext ? null, mesa ? null
 , xineramaSupport ? true, libXinerama ? null
@@ -28,7 +28,7 @@
 }:
 
 assert fontconfigSupport -> (fontconfig != null);
-assert (!fontconfigSupport) -> (freefont_ttf != null);
+assert (!fontconfigSupport) -> (freefont-ttf != null);
 assert fribidiSupport -> (fribidi != null);
 assert x11Support -> (libX11 != null && libXext != null && mesa != null);
 assert xineramaSupport -> (libXinerama != null && x11Support);
@@ -190,7 +190,7 @@ stdenv.mkDerivation rec {
   postInstall = stdenv.lib.optionalString (!fontconfigSupport)
     ''
       mkdir -p $out/share/mplayer
-      cp ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mplayer/subfont.ttf
+      cp ${freefont-ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mplayer/subfont.ttf
       if test -f $out/share/applications/mplayer.desktop ; then
         echo "NoDisplay=True" >> $out/share/applications/mplayer.desktop
       fi
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 88b2f9d09459..01bf6f2d75b2 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchFromGitHub, makeWrapper
 , docutils, perl, pkgconfig, python3, which, ffmpeg
-, freefont_ttf, freetype, libass, libpthreadstubs
+, freefont-ttf, freetype, libass, libpthreadstubs
 , lua, lua5_sockets, libuchardet, libiconv ? null, darwin
 
 , x11Support ? true,
@@ -149,7 +149,7 @@ in stdenv.mkDerivation rec {
 
     # Use a standard font
     mkdir -p $out/share/mpv
-    ln -s ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
+    ln -s ${freefont-ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
     # Ensure youtube-dl is available in $PATH for MPV
     wrapProgram $out/bin/mpv \
       --add-flags "--script=${concatStringsSep "," scripts}" \
diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index f3554ab230e3..c237530906a3 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, xz, bzip2, perl, xorg, libdvdnav, libbluray
 , zlib, a52dec, libmad, faad2, ffmpeg, alsaLib
-, pkgconfig, dbus, fribidi, freefont_ttf, libebml, libmatroska
+, pkgconfig, dbus, fribidi, freefont-ttf, libebml, libmatroska
 , libvorbis, libtheora, speex, lua5, libgcrypt, libupnp
 , libcaca, libpulseaudio, flac, schroedinger, libxml2, librsvg
 , mpeg2dec, udev, gnutls, avahi, libcddb, libjack2, SDL, SDL_image
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
   preBuild = ''
     substituteInPlace modules/text_renderer/freetype.c --replace \
       /usr/share/fonts/truetype/freefont/FreeSerifBold.ttf \
-      ${freefont_ttf}/share/fonts/truetype/FreeSerifBold.ttf
+      ${freefont-ttf}/share/fonts/truetype/FreeSerifBold.ttf
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/data/fonts/anonymous-pro/default.nix b/pkgs/data/fonts/anonymous-pro/default.nix
index da34a2f43aa6..61f6ecbb0751 100644
--- a/pkgs/data/fonts/anonymous-pro/default.nix
+++ b/pkgs/data/fonts/anonymous-pro/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation rec {
-  name = "anonymousPro-${version}";
+  name = "anonymous-pro-${version}";
   version = "1.002";
 
   src = fetchurl {
diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
index 28fce3799683..e06ca13e752c 100644
--- a/pkgs/data/fonts/noto-fonts/default.nix
+++ b/pkgs/data/fonts/noto-fonts/default.nix
@@ -2,7 +2,7 @@
 
 rec {
   # 18MB
-  noto-fonts = let version = "git-2016-03-29"; in stdenv.mkDerivation {
+  noto = let version = "git-2016-03-29"; in stdenv.mkDerivation {
     name = "noto-fonts-${version}";
 
     src = fetchFromGitHub {
@@ -49,7 +49,7 @@ rec {
     };
   };
   # 89MB
-  noto-fonts-cjk = let version = "1.004"; in stdenv.mkDerivation {
+  noto-cjk = let version = "1.004"; in stdenv.mkDerivation {
     name = "noto-fonts-cjk-${version}";
 
     src = fetchurl {
@@ -93,7 +93,7 @@ rec {
     };
   };
   # 12MB
-  noto-fonts-emoji = let version = "git-2016-03-17"; in stdenv.mkDerivation {
+  noto-emoji = let version = "git-2016-03-17"; in stdenv.mkDerivation {
     name = "noto-fonts-emoji-${version}";
 
     src = fetchFromGitHub {
diff --git a/pkgs/data/fonts/redhat-liberation-fonts/binary.nix b/pkgs/data/fonts/redhat-liberation-fonts/binary.nix
index 9cbe951cf4ae..2c8f97bf4b11 100644
--- a/pkgs/data/fonts/redhat-liberation-fonts/binary.nix
+++ b/pkgs/data/fonts/redhat-liberation-fonts/binary.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, liberation_ttf_from_source }:
+{ stdenv, fetchurl, liberation-ttf-from-source }:
 
 stdenv.mkDerivation rec {
   version = "2.00.1";
@@ -16,5 +16,5 @@ stdenv.mkDerivation rec {
     cp -v AUTHORS ChangeLog COPYING License.txt README "$out/doc/${name}" || true
   '';
 
-  inherit (liberation_ttf_from_source) meta;
+  inherit (liberation-ttf-from-source) meta;
 }
diff --git a/pkgs/data/fonts/unifont_upper/default.nix b/pkgs/data/fonts/unifont_upper/default.nix
index 27440a2a95da..0247d3728655 100644
--- a/pkgs/data/fonts/unifont_upper/default.nix
+++ b/pkgs/data/fonts/unifont_upper/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "unifont_upper-${version}";
+  name = "unifont-upper-${version}";
   version = "9.0.01";
 
   ttf = fetchurl {
diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index 50199852ae2f..e29e34763f7d 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, cpio, pkgconfig, file, which, unzip, zip, xorg, cups, freetype
-, alsaLib, bootjdk, cacert, perl, liberation_ttf, fontconfig, zlib
+, alsaLib, bootjdk, cacert, perl, liberation-ttf, fontconfig, zlib
 , setJavaClassPath
 , minimal ? false
 , enableInfinality ? true # font rendering patch
@@ -68,7 +68,7 @@ let
       cpio file which unzip zip
       xorg.libX11 xorg.libXt xorg.libXext xorg.libXrender xorg.libXtst
       xorg.libXi xorg.libXinerama xorg.libXcursor xorg.lndir
-      cups freetype alsaLib perl liberation_ttf fontconfig bootjdk zlib
+      cups freetype alsaLib perl liberation-ttf fontconfig bootjdk zlib
     ];
 
     prePatch = ''
@@ -140,7 +140,7 @@ let
       mv $out/lib/openjdk/jre $jre/lib/openjdk/
       mkdir $out/lib/openjdk/jre
       mkdir -p $jre/lib/openjdk/jre/lib/fonts/fallback
-      lndir ${liberation_ttf}/share/fonts/truetype $jre/lib/openjdk/jre/lib/fonts/fallback
+      lndir ${liberation-ttf}/share/fonts/truetype $jre/lib/openjdk/jre/lib/fonts/fallback
       lndir $jre/lib/openjdk/jre $out/lib/openjdk/jre
 
       rm -rf $out/lib/openjdk/jre/bina
diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 8e462ffaacc7..2fb6db99d3ba 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, makeFontsConf, makeWrapper
-, cairo, coreutils, fontconfig, freefont_ttf
+, cairo, coreutils, fontconfig, freefont-ttf
 , glib, gmp, gtk2, libffi, libjpeg, libpng
 , libtool, mpfr, openssl, pango, poppler
 , readline, sqlite
@@ -9,7 +9,7 @@
 let
 
   fontsConf = makeFontsConf {
-    fontDirectories = [ freefont_ttf ];
+    fontDirectories = [ freefont-ttf ];
   };
 
   libPath = stdenv.lib.makeLibraryPath [
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 550ec2bf5c31..67a2322111b8 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, pkgconfig, freetype, expat, libxslt, dejavu_fonts
+{ stdenv, fetchurl, fetchpatch, pkgconfig, freetype, expat, libxslt, dejavu
 , substituteAll }:
 
 /** Font configuration scheme
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     "--with-cache-dir=/var/cache/fontconfig" # otherwise the fallback is in $out/
     "--disable-docs"
     # just <1MB; this is what you get when loading config fails for some reason
-    "--with-default-fonts=${dejavu_fonts.minimal}"
+    "--with-default-fonts=${dejavu.minimal}"
   ];
 
   # We should find a better way to access the arch reliably.
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     cd "$out/etc/fonts"
-    "${libxslt.bin}/bin/xsltproc" --stringparam fontDirectories "${dejavu_fonts.minimal}" \
+    "${libxslt.bin}/bin/xsltproc" --stringparam fontDirectories "${dejavu.minimal}" \
       --stringparam fontconfigConfigVersion "${configVersion}" \
       --path $out/share/xml/fontconfig \
       ${./make-fonts-conf.xsl} $out/etc/fonts/fonts.conf \
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index 3cd4a894b37f..c4e5b7fa2cce 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -1,10 +1,10 @@
-{ runCommand, libxslt, fontconfig, dejavu_fonts, fontDirectories }:
+{ runCommand, libxslt, fontconfig, dejavu, fontDirectories }:
 
 runCommand "fonts.conf"
   {
     buildInputs = [ libxslt fontconfig ];
     # Add a default font for non-nixos systems, <1MB and in nixos defaults.
-    fontDirectories = fontDirectories ++ [ dejavu_fonts.minimal ];
+    fontDirectories = fontDirectories ++ [ dejavu.minimal ];
   }
   ''
     xsltproc --stringparam fontDirectories "$fontDirectories" \
diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
index b9f78ca364aa..ac48f55610f5 100644
--- a/pkgs/games/arx-libertatis/default.nix
+++ b/pkgs/games/arx-libertatis/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchgit, cmake, zlib, boost,
   openal, glm, freetype, mesa, glew, SDL2,
-  dejavu_fonts, inkscape, optipng, imagemagick }:
+  dejavu, inkscape, optipng, imagemagick }:
 
 stdenv.mkDerivation rec {
   name = "arx-libertatis-${version}";
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     ln -sf \
-      ${dejavu_fonts}/share/fonts/truetype/DejaVuSansMono.ttf \
+      ${dejavu}/share/fonts/truetype/DejaVuSansMono.ttf \
       $out/share/games/arx/misc/dejavusansmono.ttf
   '';
   
diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index 2a1e9232c230..f0cf642ded73 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses
-, dejavu_fonts, libpng, SDL2, SDL2_image, mesa, freetype, pngcrush
+, dejavu, libpng, SDL2, SDL2_image, mesa, freetype, pngcrush
 , tileMode ? false
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=$(out)" "FORCE_CC=gcc" "FORCE_CXX=g++" "HOSTCXX=g++"
                 "SAVEDIR=~/.crawl" "sqlite=${sqlite.dev}" ]
-           ++ stdenv.lib.optionals tileMode [ "TILES=y" "dejavu_fonts=${dejavu_fonts}" ];
+           ++ stdenv.lib.optionals tileMode [ "TILES=y" "dejavu_fonts=${dejavu}" ];
 
   postInstall = if tileMode then "mv $out/bin/crawl $out/bin/crawl-tiles" else "";
 
diff --git a/pkgs/servers/x11/xquartz/default.nix b/pkgs/servers/x11/xquartz/default.nix
index 9b7844960a23..1bdd0d0995d6 100644
--- a/pkgs/servers/x11/xquartz/default.nix
+++ b/pkgs/servers/x11/xquartz/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, buildEnv, makeFontsConf, gnused, writeScript, xorg, bashInteractive, substituteAll, xterm, makeWrapper, ruby
 , openssl, quartz-wm, fontconfig, xkeyboard_config, xlsfonts, xfontsel
-, ttf_bitstream_vera, freefont_ttf, liberation_ttf_binary
+, ttf-bitstream-vera, freefont-ttf, liberation-ttf-binary
 , shell ? "${bashInteractive}/bin/bash"
 }:
 
@@ -62,9 +62,9 @@ let
   fontDirs = [
     xorg.fontbhlucidatypewriter100dpi
     xorg.fontbhlucidatypewriter75dpi
-    ttf_bitstream_vera
-    freefont_ttf
-    liberation_ttf_binary
+    ttf-bitstream-vera
+    freefont-ttf
+    liberation-ttf-binary
     xorg.fontbh100dpi
     xorg.fontmiscmisc
     xorg.fontcursormisc
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a8b2845f092..3dd7a43386a7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -103,7 +103,7 @@ doNotDisplayTwice rec {
   system_config_printer = system-config-printer;  # added 2016-01-03
   telepathy_qt5 = qt5.telepathy;  # added 2015-12-19
   tftp_hpa = tftp-hpa; # added 2015-04-03
-  ucsFonts = fonts.ucs-fonts; # added 2016-07-15
+  ucsFonts = fonts.ucs; # added 2016-07-15
   usb_modeswitch = usb-modeswitch; # added 2016-05-10
   vimbWrapper = vimb; # added 2015-01
   vimprobable2Wrapper = vimprobable2; # added 2015-01
@@ -115,32 +115,50 @@ doNotDisplayTwice rec {
   youtubeDL = youtube-dl;  # added 2014-10-26
   m3d-linux = m33-linux; # added 2016-08-13
 
-  # added 2016-09-24
-  inherit (fonts) andagii anonymousPro arkpandora_ttf aurulent-sans
-    baekmuk-ttf bakoma_ttf cabin caladea cantarell_fonts carlito comfortaa
-    comic-neue comic-relief corefonts culmus clearlyU cm_unicode crimson
-    dejavu_fonts dejavu_fontsEnv dina-font dina-font-pcf dosis dosemu_fonts
-    eb-garamond emojione encode-sans fantasque-sans-mono fira fira-code
-    fira-mono font-awesome-ttf freefont_ttf font-droid gentium
-    gentium-book-basic gohufont google-fonts gyre-fonts hack-font hasklig
-    helvetica-neue-lt-std hanazono inconsolata inconsolata-lgc iosevka
-    ipafont ipaexfont junicode kawkab-mono-font kochi-substitute
-    kochi-substitute-naga10 lato league-of-moveable-type
-    liberation_ttf_from_source liberation_ttf_binary liberation_ttf
-    liberationsansnarrow liberationsansnarrow_binary libertine
-    libre-baskerville libre-bodoni libre-caslon libre-franklin lmmath lmodern
-    lobster-two lohit-fonts marathi-cursive meslo-lg mononoki montserrat
-    mph_2b_damase mplus-outline-fonts mro-unicode nafees nerdfonts
-    norwester-font noto-fonts noto-fonts-cjk noto-fonts-emoji oldstandard
-    oldsindhi open-dyslexic opensans-ttf orbitron oxygenfonts pecita
-    paratype-pt-mono paratype-pt-sans paratype-pt-serif poly powerline-fonts
-    profont proggyfonts sampradaya signwriting soundfont-fluid stix-otf
-    symbola aegyptus akkadian anatolian maya unidings musica analecta
-    quattrocento quattrocento-sans roboto roboto-mono roboto-slab
-    source-code-pro source-sans-pro source-serif-pro sourceHanSansPackages
-    source-han-sans-japanese source-han-sans-korean
+  # added 2016-09-26
+  anonymousPro = fonts.anonymous-pro;
+  arkpandora_ttf = fonts.arkpandora-ttf;
+  bakoma_ttf = fonts.bakoma-ttf;
+  cantarell_fonts = fonts.cantarell;
+  cm_unicode = fonts.cm-unicode;
+  dejavu_fonts = fonts.dejavu;
+  dosemu = fonts.dosemu_fonts;
+  freefont_ttf = fonts.freefont-ttf;
+  liberation_ttf_from_source = fonts.liberation-ttf-from-source;
+  liberation_ttf_binary = fonts.liberation-ttf-binary;
+  liberation_ttf = fonts.liberation-ttf;
+  liberationsansnarrow_binary = fonts.liberationsansnarrow-binary;
+  mph_2b_damase = fonts.mph-2b-damase;
+  norwester-font = fonts.norwester;
+  noto-fonts = fonts.noto;
+  noto-fonts-cjk = fonts.noto-cjk;
+  noto-fonts-emoji = fonts.noto-emoji;
+  tempora_lgc = fonts.tempora-lgc;
+  terminus_font = fonts.terminus;
+  ttf_bitstream_vera = fonts.ttf-bitstream-vera;
+  ubuntu_font_family = fonts.ubuntu;
+  ucs-fonts = fonts.ucs;
+  unifont_upper = fonts.unifont-upper;
+  wqy_microhei = fonts.wqy-microhei;
+  wqy_zenhei = fonts.wqy-zenhei;
+  inherit (fonts) andagii aurulent-sans baekmuk-ttf cabin caladea carlito
+    comfortaa comic-neue comic-relief corefonts culmus clearlyU crimson
+    dejavu_fontsEnv dina-font dina-font-pcf dosis eb-garamond emojione
+    encode-sans fantasque-sans-mono fira fira-code fira-mono font-awesome-ttf
+    font-droid gentium gentium-book-basic gohufont google-fonts gyre-fonts
+    hack-font hasklig helvetica-neue-lt-std hanazono inconsolata
+    inconsolata-lgc iosevka ipafont ipaexfont junicode kawkab-mono-font
+    kochi-substitute kochi-substitute-naga10 lato league-of-moveable-type
+    liberationsansnarrow libertine libre-baskerville libre-bodoni libre-caslon
+    libre-franklin lmmath lmodern lobster-two lohit-fonts marathi-cursive
+    meslo-lg mononoki montserrat mplus-outline-fonts mro-unicode nafees
+    nerdfonts oldstandard oldsindhi open-dyslexic opensans-ttf orbitron
+    oxygenfonts pecita paratype-pt-mono paratype-pt-sans paratype-pt-serif
+    poly powerline-fonts profont proggyfonts sampradaya signwriting
+    soundfont-fluid stix-otf symbola aegyptus akkadian anatolian maya unidings
+    musica analecta quattrocento quattrocento-sans roboto roboto-mono
+    roboto-slab source-code-pro source-sans-pro source-serif-pro
+    sourceHanSansPackages source-han-sans-japanese source-han-sans-korean
     source-han-sans-simplified-chinese source-han-sans-traditional-chinese
-    tai-ahom tewi-font theano tempora_lgc terminus_font tipa ttf_bitstream_vera
-    ubuntu_font_family ucs-fonts uni-vga unifont unifont_upper vistafonts
-    wqy_microhei wqy_zenhei xits-math;
+    tai-ahom tewi-font theano tipa uni-vga unifont vistafonts xits-math;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbc9732f674f..e76c930fe892 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3233,7 +3233,7 @@ in
   profile-sync-daemon = callPackage ../tools/misc/profile-sync-daemon { };
 
   projectm = callPackage ../applications/audio/projectm {
-    inherit (fonts) ttf_bitstream_vera;
+    inherit (fonts) ttf-bitstream-vera;
   };
 
   proot = callPackage ../tools/system/proot { };
@@ -4852,7 +4852,7 @@ in
       callPackage ../development/compilers/openjdk-darwin/8.nix { }
     else
       callPackage ../development/compilers/openjdk/8.nix {
-        inherit (fonts) liberation_ttf;
+        inherit (fonts) liberation-ttf;
         bootjdk = callPackage ../development/compilers/openjdk/bootstrap.nix { version = "8"; };
       };
 
@@ -6165,7 +6165,7 @@ in
   pyrex096 = callPackage ../development/interpreters/pyrex/0.9.6.nix { };
 
   racket = callPackage ../development/interpreters/racket {
-    inherit (fonts) freefont_ttf;
+    inherit (fonts) freefont-ttf;
   };
 
   rakudo = callPackage ../development/interpreters/rakudo {
@@ -6773,9 +6773,7 @@ in
   neoload = callPackage ../development/tools/neoload {
     licenseAccepted = (config.neoload.accept_license or false);
     fontsConf = makeFontsConf {
-      fontDirectories = [
-        dejavu_fonts.minimal
-      ];
+      fontDirectories = [ fonts.dejavu.minimal ];
     };
   };
 
@@ -7499,7 +7497,7 @@ in
   fontconfig_210 = callPackage ../development/libraries/fontconfig/2.10.nix { };
 
   fontconfig = callPackage ../development/libraries/fontconfig {
-    inherit (fonts) dejavu_fonts;
+    inherit (fonts) dejavu;
   };
 
   fontconfig-ultimate = callPackage ../development/libraries/fontconfig-ultimate {};
@@ -7509,7 +7507,7 @@ in
   makeFontsConf = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
     callPackage ../development/libraries/fontconfig/make-fonts-conf.nix {
       inherit fontconfig fontDirectories;
-      inherit (fonts) dejavu_fonts;
+      inherit (fonts) dejavu;
     };
 
   makeFontsCache = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
@@ -9497,7 +9495,7 @@ in
     telepathy = callPackage ../development/libraries/telepathy/qt { };
 
     vlc = lowPrio (callPackage ../applications/video/vlc {
-      inherit (fonts) freefont_ttf;
+      inherit (fonts) freefont-ttf;
       qt4 = null;
       withQt5 = true;
       ffmpeg = ffmpeg_2;
@@ -10989,7 +10987,7 @@ in
   xqilla = callPackage ../development/tools/xqilla { };
 
   xquartz = callPackage ../servers/x11/xquartz {
-    inherit (fonts) ttf_bitstream_vera freefont_ttf liberation_ttf_binary;
+    inherit (fonts) ttf-bitstream-vera freefont-ttf liberation-ttf-binary;
   };
   quartz-wm = callPackage ../servers/x11/quartz-wm {
     stdenv = clangStdenv;
@@ -13386,7 +13384,7 @@ in
   gmu = callPackage ../applications/audio/gmu { };
 
   gnash = callPackage ../applications/video/gnash {
-    inherit (fonts) freefont_ttf;
+    inherit (fonts) freefont-ttf;
     inherit (gnome2) gtkglext;
     xulrunner = firefox-unwrapped;
   };
@@ -13449,7 +13447,7 @@ in
   gollum = callPackage ../applications/misc/gollum { };
 
   google-chrome = callPackage ../applications/networking/browsers/google-chrome {
-    inherit (fonts) liberation_ttf;
+    inherit (fonts) liberation-ttf;
     gconf = gnome2.GConf;
   };
 
@@ -13820,7 +13818,7 @@ in
     bluez5 = bluez5_28;
     fontsConf = makeFontsConf {
       fontDirectories = [
-        fonts.freefont_ttf xorg.fontmiscmisc
+        fonts.freefont-ttf xorg.fontmiscmisc
       ];
     };
     clucene_core = clucene_core_2;
@@ -13839,7 +13837,7 @@ in
     bluez5 = bluez5_28;
     fontsConf = makeFontsConf {
       fontDirectories = [
-        fonts.freefont_ttf xorg.fontmiscmisc
+        fonts.freefont-ttf xorg.fontmiscmisc
       ];
     };
     mdds = mdds_0_12_1;
@@ -14073,7 +14071,7 @@ in
   normalize = callPackage ../applications/audio/normalize { };
 
   mplayer = callPackage ../applications/video/mplayer ({
-    inherit (fonts) freefont_ttf;
+    inherit (fonts) freefont-ttf;
     pulseSupport = config.pulseaudio or false;
     libdvdnav = libdvdnav_4_2_1;
   } // (config.mplayer or {}));
@@ -14085,7 +14083,7 @@ in
     };
 
   mpv = callPackage ../applications/video/mpv rec {
-    inherit (fonts) freefont_ttf;
+    inherit (fonts) freefont-ttf;
     lua = lua5_1;
     lua5_sockets = lua5_1_sockets;
     youtube-dl = pythonPackages.youtube-dl;
@@ -14186,7 +14184,7 @@ in
   };
 
   synfigstudio = callPackage ../applications/graphics/synfigstudio {
-    fontsConf = makeFontsConf { fontDirectories = [ freefont_ttf ]; };
+    fontsConf = makeFontsConf { fontDirectories = [ freefont-ttf ]; };
     inherit (gnome3) defaultIconTheme;
   };
 
@@ -14705,7 +14703,7 @@ in
   seq24 = callPackage ../applications/audio/seq24 { };
 
   setbfree = callPackage ../applications/audio/setbfree {
-    inherit (fonts) ttf_bitstream_vera;
+    inherit (fonts) ttf-bitstream-vera;
   };
 
   sflphone = callPackage ../applications/networking/instant-messengers/sflphone {
@@ -15246,7 +15244,7 @@ in
   vkeybd = callPackage ../applications/audio/vkeybd {};
 
   vlc = callPackage ../applications/video/vlc {
-    inherit (fonts) freefont_ttf;
+    inherit (fonts) freefont-ttf;
     ffmpeg = ffmpeg_2;
     libva = libva-full; # also wants libva-x11
   };
@@ -15414,7 +15412,7 @@ in
   x2vnc = callPackage ../tools/X11/x2vnc { };
 
   x42-plugins = callPackage ../applications/audio/x42-plugins {
-    inherit (fonts) freefont_ttf;
+    inherit (fonts) freefont-ttf;
   };
 
   xaos = callPackage ../applications/graphics/xaos {
@@ -15685,7 +15683,7 @@ in
   armagetronad = callPackage ../games/armagetronad { };
 
   arx-libertatis = callPackage ../games/arx-libertatis {
-    inherit (fonts) dejavu_fonts;
+    inherit (fonts) dejavu;
   };
 
   asc = callPackage ../games/asc {
@@ -15764,7 +15762,7 @@ in
   };
 
   crawl = callPackage ../games/crawl {
-    inherit (fonts) dejavu_fonts;
+    inherit (fonts) dejavu;
   };
 
   crrcsim = callPackage ../games/crrcsim {};
@@ -16848,7 +16846,7 @@ in
   glucose-syrup = callPackage ../applications/science/logic/glucose/syrup.nix { };
 
   hol = callPackage ../applications/science/logic/hol {
-    inherit (fonts) liberation_ttf;
+    inherit (fonts) liberation-ttf;
   };
 
   hol_light = callPackage ../applications/science/logic/hol_light {
diff --git a/pkgs/top-level/fonts.nix b/pkgs/top-level/fonts.nix
index 05d916d23f1f..59869f182ed8 100644
--- a/pkgs/top-level/fonts.nix
+++ b/pkgs/top-level/fonts.nix
@@ -5,21 +5,21 @@ rec {
 
   andagii = callPackage ../data/fonts/andagii { };
 
-  anonymousPro = callPackage ../data/fonts/anonymous-pro { };
+  anonymous-pro = callPackage ../data/fonts/anonymous-pro { };
 
-  arkpandora_ttf = callPackage ../data/fonts/arkpandora { };
+  arkpandora-ttf = callPackage ../data/fonts/arkpandora { };
 
   aurulent-sans = callPackage ../data/fonts/aurulent-sans { };
 
   baekmuk-ttf = callPackage ../data/fonts/baekmuk-ttf { };
 
-  bakoma_ttf = callPackage ../data/fonts/bakoma-ttf { };
+  bakoma-ttf = callPackage ../data/fonts/bakoma-ttf { };
 
   cabin = callPackage ../data/fonts/cabin { };
 
   caladea = callPackage ../data/fonts/caladea {};
 
-  cantarell_fonts = callPackage ../data/fonts/cantarell-fonts { };
+  cantarell = callPackage ../data/fonts/cantarell-fonts { };
 
   carlito = callPackage ../data/fonts/carlito {};
 
@@ -35,18 +35,18 @@ rec {
 
   clearlyU = callPackage ../data/fonts/clearlyU { };
 
-  cm_unicode = callPackage ../data/fonts/cm-unicode {};
+  cm-unicode = callPackage ../data/fonts/cm-unicode {};
 
   crimson = callPackage ../data/fonts/crimson {};
 
-  dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts {
+  dejavu = lowPrio (callPackage ../data/fonts/dejavu-fonts {
     inherit (perlPackages) FontTTF;
   });
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
   dejavu_fontsEnv = buildEnv {
-    name = "${dejavu_fonts.name}";
-    paths = [ dejavu_fonts.out ];
+    name = "${dejavu.name}";
+    paths = [ dejavu.out ];
   };
 
   dina-font = callPackage ../data/fonts/dina { };
@@ -55,7 +55,7 @@ rec {
 
   dosis = callPackage ../data/fonts/dosis { };
 
-  dosemu_fonts = callPackage ../data/fonts/dosemu-fonts { };
+  dosemu = callPackage ../data/fonts/dosemu-fonts { };
 
   eb-garamond = callPackage ../data/fonts/eb-garamond { };
 
@@ -76,7 +76,7 @@ rec {
 
   font-awesome-ttf = callPackage ../data/fonts/font-awesome-ttf { };
 
-  freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
+  freefont-ttf = callPackage ../data/fonts/freefont-ttf { };
 
   font-droid = callPackage ../data/fonts/droid { };
 
@@ -118,14 +118,14 @@ rec {
 
   league-of-moveable-type = callPackage ../data/fonts/league-of-moveable-type {};
 
-  liberation_ttf_from_source = callPackage ../data/fonts/redhat-liberation-fonts { };
-  liberation_ttf_binary = callPackage ../data/fonts/redhat-liberation-fonts/binary.nix {
-    inherit liberation_ttf_from_source;
+  liberation-ttf-from-source = callPackage ../data/fonts/redhat-liberation-fonts { };
+  liberation-ttf-binary = callPackage ../data/fonts/redhat-liberation-fonts/binary.nix {
+    inherit liberation-ttf-from-source;
   };
-  liberation_ttf = liberation_ttf_binary;
+  liberation-ttf = liberation-ttf-binary;
 
   liberationsansnarrow = callPackage ../data/fonts/liberationsansnarrow { };
-  liberationsansnarrow_binary = callPackage ../data/fonts/liberationsansnarrow/binary.nix {
+  liberationsansnarrow-binary = callPackage ../data/fonts/liberationsansnarrow/binary.nix {
     inherit liberationsansnarrow;
   };
 
@@ -159,7 +159,7 @@ rec {
 
   montserrat = callPackage ../data/fonts/montserrat { };
 
-  mph_2b_damase = callPackage ../data/fonts/mph-2b-damase { };
+  mph-2b-damase = callPackage ../data/fonts/mph-2b-damase { };
 
   mplus-outline-fonts = callPackage ../data/fonts/mplus-outline-fonts { };
 
@@ -169,10 +169,9 @@ rec {
 
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
 
-  norwester-font = callPackage ../data/fonts/norwester  {};
+  norwester = callPackage ../data/fonts/norwester  {};
 
-  inherit (callPackages ../data/fonts/noto-fonts {})
-    noto-fonts noto-fonts-cjk noto-fonts-emoji;
+  inherit (callPackages ../data/fonts/noto-fonts {}) noto noto-cjk noto-emoji;
 
   oldstandard = callPackage ../data/fonts/oldstandard { };
 
@@ -239,29 +238,29 @@ rec {
 
   theano = callPackage ../data/fonts/theano { };
 
-  tempora_lgc = callPackage ../data/fonts/tempora-lgc { };
+  tempora-lgc = callPackage ../data/fonts/tempora-lgc { };
 
-  terminus_font = callPackage ../data/fonts/terminus-font { };
+  terminus = callPackage ../data/fonts/terminus-font { };
 
   tipa = callPackage ../data/fonts/tipa { };
 
-  ttf_bitstream_vera = callPackage ../data/fonts/ttf-bitstream-vera { };
+  ttf-bitstream-vera = callPackage ../data/fonts/ttf-bitstream-vera { };
 
-  ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
+  ubuntu = callPackage ../data/fonts/ubuntu-font-family { };
 
-  ucs-fonts = callPackage ../data/fonts/ucs-fonts { };
+  ucs = callPackage ../data/fonts/ucs-fonts { };
 
   uni-vga = callPackage ../data/fonts/uni-vga { };
 
   unifont = callPackage ../data/fonts/unifont { };
 
-  unifont_upper = callPackage ../data/fonts/unifont_upper { };
+  unifont-upper = callPackage ../data/fonts/unifont_upper { };
 
   vistafonts = callPackage ../data/fonts/vista-fonts { };
 
-  wqy_microhei = callPackage ../data/fonts/wqy-microhei { };
+  wqy-microhei = callPackage ../data/fonts/wqy-microhei { };
 
-  wqy_zenhei = callPackage ../data/fonts/wqy-zenhei { };
+  wqy-zenhei = callPackage ../data/fonts/wqy-zenhei { };
 
   xits-math = callPackage ../data/fonts/xits-math { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6427576d263c..4ff3eb82b19e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3164,7 +3164,7 @@ in modules // {
     # checkPhase require at least one 'normal' font and one 'monospace',
     # otherwise glyph tests fails
     FONTCONFIG_FILE = pkgs.makeFontsConf {
-      fontDirectories = [ pkgs.fonts.freefont_ttf ];
+      fontDirectories = [ pkgs.fonts.freefont-ttf ];
     };
 
     buildInputs = with self; [ pytest pkgs.glibcLocales ];
