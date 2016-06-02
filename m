From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove mpvWithScripts in favor of scripts argument
Date: Thu, 02 Jun 2016 18:15:42 +0000
Message-ID: <15936.patch.7d6c21dc31ef@nixpkgs.nixlore.dev>
In-Reply-To: <15936@nixpkgs.nixlore.dev>
References: <15936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15936/commits/7d6c21dc31ef8bcb0526194a865cb346baa4eb74
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig proposed (and provided the code) for an implementation of
mpvWithScripts that doesn’t use a wrapper function, but directly uses
the `scripts` argument.

Now already existing features are merged correctly with features
set by scripts.
---
 pkgs/applications/video/mpv/default.nix       | 269 ++++++++++--------
 .../video/mpv/scripts/default.nix             |  29 --
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 146 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/applications/video/mpv/scripts/default.nix

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index bd96563a483c..baaf05d24c05 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -25,136 +25,159 @@
 , vaapiSupport ? false, libva ? null
 , waylandSupport ? false, wayland ? null, libxkbcommon ? null
 # scripts you want to be loaded by default
-# USE mpvWithScripts INSTEAD
-# TODO patch out
+# A script is a derivation that evaluates to derivation
+# which is a lua file with a name ending on .lua
+# (otherwise it is ignored by mpv, see
+# https://github.com/mpv-player/mpv/issues/3211)
+# Additionally, a script can specify that it needs options
+# of the mpv package enabled by declaring them in
+# passthru.features, e.g.
+# passthru.features = { youtubeSupport = true; };
 , scripts ? []
 }:
 
-assert x11Support -> (libX11 != null && libXext != null && mesa != null && libXxf86vm != null);
-assert xineramaSupport -> (libXinerama != null && x11Support);
-assert xvSupport -> (libXv != null && x11Support);
-assert sdl2Support -> SDL2 != null;
-assert alsaSupport -> alsaLib != null;
-assert screenSaverSupport -> libXScrnSaver != null;
-assert vdpauSupport -> libvdpau != null;
-assert dvdreadSupport -> libdvdread != null;
-assert dvdnavSupport -> libdvdnav != null;
-assert bluraySupport -> libbluray != null;
-assert speexSupport -> speex != null;
-assert theoraSupport -> libtheora != null;
-assert jackaudioSupport -> libjack2 != null;
-assert pulseSupport -> libpulseaudio != null;
-assert bs2bSupport -> libbs2b != null;
-assert libpngSupport -> libpng != null;
-assert youtubeSupport -> youtube-dl != null;
-assert cacaSupport -> libcaca != null;
-assert waylandSupport -> (wayland != null && libxkbcommon != null);
-
 let
-  inherit (stdenv.lib) optional optionals optionalString concatStringsSep;
-
-  # Purity: Waf is normally downloaded by bootstrap.py, but
-  # for purity reasons this behavior should be avoided.
-  wafVersion = "1.8.12";
-  waf = fetchurl {
-    urls = [ "http://ftp.waf.io/pub/release/waf-${wafVersion}"
-             "http://waf.io/waf-${wafVersion}" ];
-    sha256 = "12y9c352zwliw0zk9jm2lhynsjcf5jy0k1qch1c1av8hnbm2pgq1";
+  availableFeatures = {
+    inherit x11Support xineramaSupport xvSupport sdl2Support alsaSupport
+    screenSaverSupport vdpauSupport dvdreadSupport dvdnavSupport bluraySupport
+    speexSupport theoraSupport jackaudioSupport pulseSupport bs2bSupport
+    libpngSupport youtubeSupport cacaSupport encodingSupport vaapiSupport
+    waylandSupport;
   };
+  allFeatures = map (s: s.features or {}) scripts ++ [ availableFeatures ];
+  features = with stdenv.lib; zipAttrsWith
+    (feature: if availableFeatures ? feature
+               then any id
+               else throw "There is no feature flag ${feature} for mpv.")
+    allFeatures;
+
 in
 
-stdenv.mkDerivation rec {
-  name = "mpv-${version}";
-  version = "0.17.0";
+  assert x11Support -> (libX11 != null && libXext != null && mesa != null && libXxf86vm != null);
+  assert xineramaSupport -> (libXinerama != null && x11Support);
+  assert xvSupport -> (libXv != null && x11Support);
+  assert sdl2Support -> SDL2 != null;
+  assert alsaSupport -> alsaLib != null;
+  assert screenSaverSupport -> libXScrnSaver != null;
+  assert vdpauSupport -> libvdpau != null;
+  assert dvdreadSupport -> libdvdread != null;
+  assert dvdnavSupport -> libdvdnav != null;
+  assert bluraySupport -> libbluray != null;
+  assert speexSupport -> speex != null;
+  assert theoraSupport -> libtheora != null;
+  assert jackaudioSupport -> libjack2 != null;
+  assert pulseSupport -> libpulseaudio != null;
+  assert bs2bSupport -> libbs2b != null;
+  assert libpngSupport -> libpng != null;
+  assert youtubeSupport -> youtube-dl != null;
+  assert cacaSupport -> libcaca != null;
+  assert waylandSupport -> (wayland != null && libxkbcommon != null);
+
+  let
+    inherit (stdenv.lib) optional optionals optionalString concatStringsSep;
+
+    # Purity: Waf is normally downloaded by bootstrap.py, but
+    # for purity reasons this behavior should be avoided.
+    wafVersion = "1.8.12";
+    waf = fetchurl {
+      urls = [ "http://ftp.waf.io/pub/release/waf-${wafVersion}"
+              "http://waf.io/waf-${wafVersion}" ];
+      sha256 = "12y9c352zwliw0zk9jm2lhynsjcf5jy0k1qch1c1av8hnbm2pgq1";
+    };
+  in
+
+  stdenv.mkDerivation rec {
+    name = "mpv-${version}";
+    version = "0.17.0";
+
+    src = fetchurl {
+      url = "https://github.com/mpv-player/mpv/archive/v${version}.tar.gz";
+      sha256 = "0vms3viwqcwl1mrgmf2yy4c69fvv7xpbkyrl693l6zpwynqd4b30";
+    };
+
+    patchPhase = ''
+      patchShebangs ./TOOLS/
+    '';
 
-  src = fetchurl {
-    url = "https://github.com/mpv-player/mpv/archive/v${version}.tar.gz";
-    sha256 = "0vms3viwqcwl1mrgmf2yy4c69fvv7xpbkyrl693l6zpwynqd4b30";
-  };
+    NIX_LDFLAGS = optionalString x11Support "-lX11 -lXext";
+
+    configureFlags = [
+      "--enable-libmpv-shared"
+      "--disable-libmpv-static"
+      "--disable-static-build"
+      "--enable-manpage-build"
+      "--disable-build-date" # Purity
+      "--enable-zsh-comp"
+    ] ++ optional vaapiSupport  "--enable-vaapi"
+    ++ optional waylandSupport  "--enable-wayland"
+    ++ optional encodingSupport "--enable-encoding";
+
+    configurePhase = ''
+      python ${waf} configure --prefix=$out $configureFlags
+    '';
 
-  patchPhase = ''
-    patchShebangs ./TOOLS/
-  '';
-
-  NIX_LDFLAGS = optionalString x11Support "-lX11 -lXext";
-
-  configureFlags = [
-    "--enable-libmpv-shared"
-    "--disable-libmpv-static"
-    "--disable-static-build"
-    "--enable-manpage-build"
-    "--disable-build-date" # Purity
-    "--enable-zsh-comp"
-  ] ++ optional vaapiSupport  "--enable-vaapi"
-  ++ optional waylandSupport  "--enable-wayland"
-  ++ optional encodingSupport "--enable-encoding";
-
-  configurePhase = ''
-    python ${waf} configure --prefix=$out $configureFlags
-  '';
-
-  nativeBuildInputs = [ docutils makeWrapper perl pkgconfig python which ];
-
-  buildInputs = [
-    # TODO: Make sure ffmpeg definitely compiles with the right flags.
-    # From the readme:
-    #   - libx264/libmp3lame/libfdk-aac if you want to use encoding (has to be
-    #     explicitly enabled when compiling ffmpeg)
-    # See also https://github.com/NixOS/nixpkgs/issues/15930
-    ffmpeg freetype libass libpthreadstubs lua lua5_sockets libuchardet rubberband
-  ] ++ optionals x11Support [ libX11 libXext mesa libXxf86vm ]
-    ++ optional alsaSupport alsaLib
-    ++ optional xvSupport libXv
-    ++ optional theoraSupport libtheora
-    ++ optional xineramaSupport libXinerama
-    ++ optional dvdreadSupport libdvdread
-    ++ optionals dvdnavSupport [ libdvdnav libdvdnav.libdvdread ]
-    ++ optional bluraySupport libbluray
-    ++ optional jackaudioSupport libjack2
-    ++ optional pulseSupport libpulseaudio
-    ++ optional screenSaverSupport libXScrnSaver
-    ++ optional vdpauSupport libvdpau
-    ++ optional speexSupport speex
-    ++ optional bs2bSupport libbs2b
-    ++ optional libpngSupport libpng
-    ++ optional youtubeSupport youtube-dl
-    ++ optional sdl2Support SDL2
-    ++ optional cacaSupport libcaca
-    ++ optional vaapiSupport libva
-    ++ optionals waylandSupport [ wayland libxkbcommon ];
-
-  enableParallelBuilding = true;
-
-  buildPhase = ''
-    python ${waf} build
-  '';
-
-  installPhase = ''
-    python ${waf} install
-
-    # Use a standard font
-    mkdir -p $out/share/mpv
-    ln -s ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
-  '' + optionalString youtubeSupport ''
-    # Ensure youtube-dl is available in $PATH for MPV
-    wrapProgram $out/bin/mpv \
-      --prefix PATH : "${youtube-dl}/bin" \
-      --add-flags "--script=${concatStringsSep "," scripts}"
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A media player that supports many video formats (MPlayer and mplayer2 fork)";
-    homepage = http://mpv.io;
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres fuuzetsu ];
-    platforms = platforms.linux;
-
-    longDescription = ''
-      mpv is a free and open-source general-purpose video player,
-      based on the MPlayer and mplayer2 projects, with great
-      improvements above both.
+    nativeBuildInputs = [ docutils makeWrapper perl pkgconfig python which ];
+
+    buildInputs = [
+      # TODO: Make sure ffmpeg definitely compiles with the right flags.
+      # From the readme:
+      #   - libx264/libmp3lame/libfdk-aac if you want to use encoding (has to be
+      #     explicitly enabled when compiling ffmpeg)
+      # See also https://github.com/NixOS/nixpkgs/issues/15930
+      ffmpeg freetype libass libpthreadstubs lua lua5_sockets libuchardet rubberband
+    ] ++ optionals x11Support [ libX11 libXext mesa libXxf86vm ]
+      ++ optional alsaSupport alsaLib
+      ++ optional xvSupport libXv
+      ++ optional theoraSupport libtheora
+      ++ optional xineramaSupport libXinerama
+      ++ optional dvdreadSupport libdvdread
+      ++ optionals dvdnavSupport [ libdvdnav libdvdnav.libdvdread ]
+      ++ optional bluraySupport libbluray
+      ++ optional jackaudioSupport libjack2
+      ++ optional pulseSupport libpulseaudio
+      ++ optional screenSaverSupport libXScrnSaver
+      ++ optional vdpauSupport libvdpau
+      ++ optional speexSupport speex
+      ++ optional bs2bSupport libbs2b
+      ++ optional libpngSupport libpng
+      ++ optional youtubeSupport youtube-dl
+      ++ optional sdl2Support SDL2
+      ++ optional cacaSupport libcaca
+      ++ optional vaapiSupport libva
+      ++ optionals waylandSupport [ wayland libxkbcommon ];
+
+    enableParallelBuilding = true;
+
+    buildPhase = ''
+      python ${waf} build
     '';
-  };
-}
-# TODO: investigate caca support
-# TODO: investigate lua5_sockets bug
+
+    installPhase = ''
+      python ${waf} install
+
+      # Use a standard font
+      mkdir -p $out/share/mpv
+      ln -s ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
+    '' + optionalString youtubeSupport ''
+      # Ensure youtube-dl is available in $PATH for MPV
+      wrapProgram $out/bin/mpv \
+        --prefix PATH : "${youtube-dl}/bin" \
+        --add-flags "--script=${concatStringsSep "," scripts}"
+    '';
+
+    meta = with stdenv.lib; {
+      description = "A media player that supports many video formats (MPlayer and mplayer2 fork)";
+      homepage = http://mpv.io;
+      license = licenses.gpl2Plus;
+      maintainers = with maintainers; [ AndersonTorres fuuzetsu ];
+      platforms = platforms.linux;
+
+      longDescription = ''
+        mpv is a free and open-source general-purpose video player,
+        based on the MPlayer and mplayer2 projects, with great
+        improvements above both.
+      '';
+    };
+  }
+  # TODO: investigate caca support
+  # TODO: investigate lua5_sockets bug
diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
deleted file mode 100644
index dfd2a6bf6349..000000000000
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, mpv }:
-with lib;
-
-# Function that creates an mpv with scripts enabled.
-# A script is a derivation that evaluates to derivation
-# which is a lua file with a name ending on .lua
-# (otherwise it is ignored by mpv (which is a bug TODO))
-# Additionally, a script can specify that it needs options
-# of the mpv package enabled by declaring them in
-# passthru.features, e.g.
-# passthru.features = { youtubeSupport = true; };
-scripts:
-
-  assert isList scripts;
-  assert all (s: s.passthru ? features
-                 && all isBool (attrValues s.passthru.features)
-             ) scripts;
-
-  let features = foldAttrs
-                   (a: b: a||b)
-                   false
-                   (map (s: s.passthru.features) scripts);
-
-  in mpv.override (
-       { scripts = scripts; }
-       // features
-     )
-
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93b18c09ee7a..061ee0f550c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13482,8 +13482,6 @@ in
     vaapiSupport = config.mpv.vaapiSupport or false;
   };
 
-  mpvWithScripts = callPackage ../applications/video/mpv/scripts {};
-
   mpvScripts = {
     convert = callPackage ../applications/video/mpv/scripts/convert.nix {};
   };
