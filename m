From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mplayer: fix darwin build
Date: Mon, 07 Mar 2016 03:00:31 +0000
Message-ID: <13727.patch.28bf5ca58199@nixpkgs.nixlore.dev>
In-Reply-To: <13727@nixpkgs.nixlore.dev>
References: <13727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13727/commits/28bf5ca58199e1c75d09a69b80d22029dc9c8e36
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mplayer/default.nix | 14 +++++++++-----
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index e05480e6c244..4234e4a0c042 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -5,11 +5,11 @@
 , x11Support ? true, libX11 ? null, libXext ? null, mesa ? null
 , xineramaSupport ? true, libXinerama ? null
 , xvSupport ? true, libXv ? null
-, alsaSupport ? true, alsaLib ? null
+, alsaSupport ? stdenv.isLinux, alsaLib ? null
 , screenSaverSupport ? true, libXScrnSaver ? null
 , vdpauSupport ? false, libvdpau ? null
-, cddaSupport ? true, cdparanoia ? null
-, dvdnavSupport ? true, libdvdnav ? null
+, cddaSupport ? !stdenv.isDarwin, cdparanoia ? null
+, dvdnavSupport ? !stdenv.isDarwin, libdvdnav ? null
 , bluraySupport ? true, libbluray ? null
 , amrSupport ? false, amrnb ? null, amrwb ? null
 , cacaSupport ? true, libcaca ? null
@@ -20,6 +20,9 @@
 , jackaudioSupport ? false, libjack2 ? null
 , pulseSupport ? false, libpulseaudio ? null
 , bs2bSupport ? false, libbs2b ? null
+, fbdevSupport ? stdenv.isLinux
+, vidixSupport ? !stdenv.isDarwin
+, IOKit ? null, Carbon ? null, Cocoa ? null
 # For screenshots
 , libpngSupport ? true, libpng ? null
 , libjpegSupport ? true, libjpeg ? null
@@ -128,6 +131,7 @@ stdenv.mkDerivation rec {
     ++ optional libpngSupport libpng
     ++ optional libjpegSupport libjpeg
     ++ optional bs2bSupport libbs2b
+    ++ optional stdenv.isDarwin [ IOKit Carbon Cocoa ]
     ;
 
   nativeBuildInputs = [ yasm ];
@@ -160,11 +164,11 @@ stdenv.mkDerivation rec {
       ${optionalString (useUnfreeCodecs && codecs != null) "--codecsdir=${codecs}"}
       ${optionalString (stdenv.isi686 || stdenv.isx86_64) "--enable-runtime-cpudetection"}
       ${optionalString fribidiSupport "--enable-fribidi"}
+      ${optionalString fbdevSupport "--enable-fbdev"}
+      ${optionalString vidixSupport "--enable-vidix"}
       --disable-xanim
       --disable-ivtv
       --disable-xvid --disable-xvid-lavc
-      --enable-vidix
-      --enable-fbdev
       --disable-ossaudio
     '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac33fb72b59a..f821840a8190 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13050,6 +13050,8 @@ let
   mplayer = callPackage ../applications/video/mplayer ({
     pulseSupport = config.pulseaudio or false;
     libdvdnav = libdvdnav_4_2_1;
+    inherit (darwin) IOKit;
+    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
   } // (config.mplayer or {}));
 
   MPlayerPlugin = browser:
