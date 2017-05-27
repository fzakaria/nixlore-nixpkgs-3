From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support] - Add CoreAudio dependency (Darwin) for Gnuradio - Use qwt6_qt4 instead of older qwt5 - qwt is not being linked by full path so install_name_tool is used on Darwin - Clean up build inputs with link to source - Enclose Darwin modifications in `optionalString` - Enable testing - Use installCheckPhase instead of (post-build) checkPhase - Add link to DYLD_LIBRARY_PATH GH issue
Date: Sat, 27 May 2017 02:56:00 +0000
Message-ID: <26144.patch.9eb133aae2bf@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144/commits/9eb133aae2bf2cea860b51da46d105c1586aec63
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnuradio/default.nix | 73 ++++++++++++++++-----
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 58 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
index 497ac298d281..6016d12f0c76 100644
--- a/pkgs/applications/misc/gnuradio/default.nix
+++ b/pkgs/applications/misc/gnuradio/default.nix
@@ -1,40 +1,51 @@
 { stdenv, fetchurl
-# core dependencies
+# Dependencies documented @ https://gnuradio.org/doc/doxygen/build_guide.html
+# => core dependencies
 , cmake, pkgconfig, git, boost, cppunit, fftw
-# python wrappers
+# => python wrappers
+# May be able to upgrade to swig3
 , python, swig2, numpy, scipy, matplotlib
-# grc - the gnu radio companion
+# => grc - the gnu radio companion
 , cheetah, pygtk
-# gr-wavelet: collection of wavelet blocks
+# => gr-wavelet: collection of wavelet blocks
 , gsl
-# gr-qtgui: the Qt-based GUI
+# => gr-qtgui: the Qt-based GUI
 , qt4, qwt, pyqt4 #, pyqwt
-# gr-wxgui: the Wx-based GUI
+# => gr-wxgui: the Wx-based GUI
 , wxPython, lxml
-# gr-audio: audio subsystems (system/OS dependent)
-, alsaLib
-# uhd: the Ettus USRP Hardware Driver Interface
+# => gr-audio: audio subsystems (system/OS dependent)
+, alsaLib   # linux   'audio-alsa'
+, CoreAudio # darwin  'audio-osx'
+# => uhd: the Ettus USRP Hardware Driver Interface
 , uhd
-# gr-video-sdl: PAL and NTSC display
+# => gr-video-sdl: PAL and NTSC display
 , SDL
 , libusb1, orc, pyopengl
 , makeWrapper
+# Hooks needed for dylib repair
+, fixDarwinDylibNames
+, fixDarwinFrameworks
 }:
 
 stdenv.mkDerivation rec {
   name = "gnuradio-${version}";
-  version = "3.7.10.1";
+  version = "3.7.11";
 
   src = fetchurl {
     url = "http://gnuradio.org/releases/gnuradio/${name}.tar.gz";
-    sha256 = "0ds9mcw8hgm03f82jvp3j4mm02ha6zvsl77lp13jzqmbqifbdmv3";
+    sha256 = "1m2jf8lafr6pr2dlm40nbvr6az8gwjfkzpbs4fxzv3l5hcqvmnc7";
   };
 
-  buildInputs = [
-    cmake pkgconfig git boost cppunit fftw python swig2 orc lxml qt4
-    qwt alsaLib SDL libusb1 uhd gsl makeWrapper
+  nativeBuildInputs = [
+    cmake pkgconfig git makeWrapper cppunit orc
   ];
 
+  buildInputs = [
+    boost fftw python swig2 lxml qt4
+    qwt SDL libusb1 uhd gsl 
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [ CoreAudio ]
+    ++ stdenv.lib.optionals stdenv.isLinux  [ alsaLib   ];
+
   propagatedBuildInputs = [
     cheetah numpy scipy matplotlib pyqt4 pygtk wxPython pyopengl
   ];
@@ -45,21 +56,49 @@ stdenv.mkDerivation rec {
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-unused-variable"
   '';
 
+  # Framework path needed for qwt6_qt4 but not qwt5
+  cmakeFlags =                             
+    stdenv.lib.optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
+
+  postBuild = 
+    stdenv.lib.optionalString stdenv.isDarwin ''
+      echo "Attempting to patch qwt-dependent libs"
+      find . "(" -name "_qtgui_swig.so" -o -name "libgnuradio-qtgui*.dylib" ")" -print -exec install_name_tool -change qwt.framework/Versions/6/qwt ${qwt}/lib/qwt.framework/Versions/6/qwt "{}" ";"
+    '';
+
   # - Ensure we get an interactive backend for matplotlib. If not the gr_plot_*
   #   programs will not display anything. Yes, $MATPLOTLIBRC must point to the
   #   *dirname* where matplotlibrc is located, not the file itself.
   # - GNU Radio core is C++ but the user interface (GUI and API) is Python, so
   #   we must wrap the stuff in bin/.
+  # Notes:
+  # - May want to use makeWrapper instead of wrapProgram
+  # - see https://github.com/NixOS/nixpkgs/issues/22688 regarding use of --prefix / python.withPackages
+  # - see https://github.com/NixOS/nixpkgs/issues/24693 regarding use of DYLD_FRAMEWORK_PATH on Darwin
   postInstall = ''
     printf "backend : Qt4Agg\n" > "$out/share/gnuradio/matplotlibrc"
 
     for file in "$out"/bin/* "$out"/share/gnuradio/examples/*/*.py; do
         wrapProgram "$file" \
             --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
-            --set MATPLOTLIBRC "$out/share/gnuradio"
+            --set MATPLOTLIBRC "$out/share/gnuradio" ${stdenv.lib.optionalString stdenv.isDarwin " --set DYLD_FRAMEWORK_PATH /System/Library/Frameworks"}
     done
   '';
 
+  doInstallCheck = true; # Check needs to run after install due to dependencies on nix store paths
+  installCheckTarget = "test"; # GNUr uses `make test` instead of `make check`
+  installCheckFlags  = ''
+    ARGS="-V" VERBOSE=1 
+  '';
+
+  # Needed b.c many tests depend on a home folder 
+  # - see https://github.com/NixOS/nixpkgs/issues/24693 regarding use of DYLD_FRAMEWORK_PATH on Darwin
+  preInstallCheck = ''
+    mkdir -p $NIX_BUILD_TOP/check-phase
+    export HOME=$NIX_BUILD_TOP/check-phase
+    ${stdenv.lib.optionalString stdenv.isDarwin "export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks"}
+  '';
+
   meta = with stdenv.lib; {
     description = "Software Defined Radio (SDR) software";
     longDescription = ''
@@ -73,7 +112,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://www.gnuradio.org;
     license = licenses.gpl3;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ bjornfor fpletz ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0947146758c0..3cd5c5ff7133 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13906,7 +13906,9 @@ with pkgs;
 
   gnuradio = callPackage ../applications/misc/gnuradio {
     inherit (python2Packages) cheetah lxml matplotlib numpy python pyopengl pyqt4 scipy wxPython pygtk;
+    inherit (darwin.apple_sdk.frameworks) CoreAudio;
     fftw = fftwFloat;
+    qwt = qwt6_qt4;
   };
 
   gnuradio-with-packages = callPackage ../applications/misc/gnuradio/wrapper.nix {
