From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/50] gnuradio: cleanup deps and inputs
Date: Sun, 05 Apr 2020 21:48:53 +0000
Message-ID: <84401.patch.bc2993f2608a@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/bc2993f2608a93135607d69c24b20678010fa833
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use enable<This> flags to enable / disable features. Currently all
features are enabled, to test the build. Add some TODOs for missing
stuff.
---
 pkgs/applications/radio/gnuradio/default.nix | 181 ++++++++++++-------
 pkgs/top-level/all-packages.nix              |   1 -
 2 files changed, 117 insertions(+), 65 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 79b0baa2d20d..f69b9c959438 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -2,47 +2,67 @@
 , fetchFromGitHub
 , makeWrapper
 , writeText
-# Dependencies documented @ https://gnuradio.org/doc/doxygen/build_guide.html
+# Dependencies documented @ https://www.gnuradio.org/doc/doxygen-3.7/build_guide.html
 # => core dependencies
 , cmake
 , pkgconfig
-, git
+, orc # optional dependency for volk submodule
+# boost 1.7 should work as well
 , boost
 , cppunit
-, fftw
-# => python wrappers
 # May be able to upgrade to swig3
-, python
-, swig2
-, numpy
-, scipy
-, matplotlib
-# => grc - the gnu radio companion
-, Mako
-, cheetah
-, pygtk # Note: GR is migrating to Mako. Cheetah should be removed for GR3.8
-# => gr-wavelet: collection of wavelet blocks
-, gsl
-# => gr-qtgui: the Qt-based GUI
-, qt4
-, qwt
-, pyqt4
-# => gr-wxgui: the Wx-based GUI
-, wxPython
-, lxml
-# => gr-audio: audio subsystems (system/OS dependent)
-, alsaLib   # linux   'audio-alsa'
-, CoreAudio # darwin  'audio-osx'
-# => uhd: the Ettus USRP Hardware Driver Interface
-, uhd
-# => gr-video-sdl: PAL and NTSC display
-, SDL
-# Other
-, libusb1
-, orc
-, pyopengl
+, swig
+, enableDoxygen ? false # docs
+, doxygen
+, python2
+, enablePython ? true
+, enableSphinx ? false # docs
+, enableRuntime ? true # needed for most features
+, enableCtrlport ? true
+, enableBlocks ? true
+, enableCompanion ? true
+# The following 3 usually go along together
+, enableFec ? true
+, enableFft ? true
+, enableFilter ? true
+, fftw ? null
+, enableAnalog ? true # needed for many other features
+, enableDigital ? true
+, enableDtv ? true
+, enableAtsc ? true
+, enableAudio ? true # needed for fcd
+, alsaLib ? null
+, libjack2 ? null
+, CoreAudio ? null # audio
+# TODO: package https://github.com/Linux-Comedi/comedilib
+, enableComedi ? false
+, enableChannels ? true
+, enableNoaa ? true
+, enablePager ? true
+, enableQtgui ? true
+, qt4 ? null
+, qwt ? null
+, enableTrellis ? true
+, enableUhd ? true
+, uhd ? null
+, enableUtils ? true # requires enablePython = true;
+, enableVideoSdl ? true
+, SDL ? null
+, enableVocoder ? true
+, enableFcd ? true
+, libusb1 ? null
+, enableWavelet ? true
+, gsl ? null
+, enableWxgui ? true
+, enableZeromq ? true
+, zeromq ? null
 }:
 
+let
+  inherit (stdenv.lib) optionals;
+  onOffBool = b: if b then "ON" else "OFF";
+in
+
 stdenv.mkDerivation rec {
   pname = "gnuradio";
   version = "3.7.14.0";
@@ -55,43 +75,45 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  pythonEnv = python2.withPackages(ps: with ps; [
+    Mako
+    six
+  ]
+    ++ optionals (enableSphinx) [ sphinx ]
+    ++ optionals (enableCompanion) [ lxml pygtk numpy cheetah ]
+    ++ optionals (enableQtgui) [ pyqt4 ]
+    ++ optionals (enableWxgui) [ wxPython ]
+  );
+
   nativeBuildInputs = [
     cmake
     pkgconfig
-    git
-    makeWrapper
     cppunit
+    swig
     orc
-  ];
+  ]
+    ++ optionals (enableDoxygen) [ doxygen ]
+    # Python is still needed as a build time dep even if python-support is not installed
+    ++ optionals (!enablePython && !enableWxgui && !enableQtgui) [ pythonEnv ]
+  ;
 
   buildInputs = [
     boost
-    fftw
-    python
-    swig2
-    lxml
-    qt4
-    qwt
-    SDL
-    libusb1
-    uhd
-    gsl
-  ] ++ stdenv.lib.optionals stdenv.isLinux  [ alsaLib   ]
-    ++ stdenv.lib.optionals stdenv.isDarwin [ CoreAudio ];
-
-  propagatedBuildInputs = [
-    Mako
-    cheetah
-    numpy
-    scipy
-    matplotlib
-    pyqt4
-    pygtk
-    wxPython
-    pyopengl
-  ];
-
-  NIX_LDFLAGS = "-lpthread";
+  ]
+    ++ optionals (enableFft || enableFilter) [ fftw ]
+    ++ optionals (enablePython || enableWxgui || enableQtgui) [ pythonEnv ]
+    ++ optionals (enableZeromq) [ zeromq ]
+    ++ optionals (enableVideoSdl) [ SDL ]
+    ++ optionals (enableUhd) [ uhd ]
+    ++ optionals (enableWavelet) [ gsl ]
+    ++ optionals (enableFcd) [ libusb1 ]
+    # we add libjack2 here unconditionally but support for it can be disabled with:
+    # gnuradio3_7.override { libjack2 = null; }
+    ++ optionals (enableAudio && stdenv.isLinux) [ alsaLib libjack2 ] 
+    ++ optionals (enableAudio && stdenv.isDarwin) [ CoreAudio ]
+    ++ optionals (enableQtgui) [ qt4 qwt ]
+    # ++ optionals (enableComedi) [ comedilib ] # not yet packaged, see TODO at top
+  ;
 
   enableParallelBuilding = true;
 
@@ -114,8 +136,39 @@ stdenv.mkDerivation rec {
   '';
 
   # Framework path needed for qwt6_qt4 but not qwt5
-  cmakeFlags =
-    stdenv.lib.optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
+  cmakeFlags = [
+    "-DENABLE_PYTHON=${onOffBool enablePython}"
+    "-DENABLE_GNURADIO_RUNTIME=${onOffBool enableRuntime}"
+    "-DENABLE_GR_CTRLPORT=${onOffBool enableCtrlport}"
+    "-DENABLE_GR_BLOCKS=${onOffBool enableBlocks}"
+    "-DENABLE_GRC=${onOffBool enableCompanion}"
+    "-DENABLE_GR_FEC=${onOffBool enableFec}"
+    "-DENABLE_GR_FFT=${onOffBool enableFft}"
+    "-DENABLE_GR_FILTER=${onOffBool enableFilter}"
+    "-DENABLE_GR_ANALOG=${onOffBool enableAnalog}"
+    "-DENABLE_GR_DIGITAL=${onOffBool enableDigital}"
+    "-DENABLE_GR_ATSC=${onOffBool enableAtsc}"
+    "-DENABLE_GR_AUDIO=${onOffBool enableAudio}"
+    "-DENABLE_GR_COMEDI=${onOffBool enableComedi}"
+    "-DENABLE_GR_CHANNELS=${onOffBool enableChannels}"
+    "-DENABLE_GR_NOAA=${onOffBool enableNoaa}"
+    "-DENABLE_GR_PAGER=${onOffBool enablePager}"
+    "-DENABLE_GR_QTGUI=${onOffBool enableQtgui}"
+    "-DENABLE_GR_TRELLIS=${onOffBool enableTrellis}"
+    "-DENABLE_GR_UHD=${onOffBool enableUhd}"
+    "-DENABLE_GR_UTILS=${onOffBool enableUtils}"
+    "-DENABLE_GR_VIDEO_SDL=${onOffBool enableVideoSdl}"
+    "-DENABLE_GR_VOCODER=${onOffBool enableVocoder}"
+    "-DENABLE_GR_FCD=${onOffBool enableFcd}"
+    "-DENABLE_GR_WAVELET=${onOffBool enableWavelet}"
+    "-DENABLE_GR_WXGUI=${onOffBool enableWxgui}"
+    "-DENABLE_GR_ZEROMQ=${onOffBool enableZeromq}"
+  ]
+    # From some reason, zeromq is not detected without this
+    ++ optionals (enableZeromq) [ "-DZEROMQ_INCLUDE_DIRS=${zeromq}/include" ]
+    # TODO: Check if needed
+    # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
+  ;
 
   # - Ensure we get an interactive backend for matplotlib. If not the gr_plot_*
   #   programs will not display anything. Yes, $MATPLOTLIBRC must point to the
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b22a35f4f5e4..a735de539203 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19284,7 +19284,6 @@ in
   gnss-sdr = callPackage ../applications/radio/gnss-sdr { boost=boost166; };
 
   gnuradio = callPackage ../applications/radio/gnuradio {
-    inherit (python2Packages) cheetah lxml Mako matplotlib numpy python pyopengl pyqt4 scipy wxPython pygtk;
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
     fftw = fftwFloat;
     qwt = qwt6_qt4;
