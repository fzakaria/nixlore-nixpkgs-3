From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/50] gnuradio: many attributes renames
Date: Sun, 05 Apr 2020 21:48:59 +0000
Message-ID: <84401.patch.4e3a18f0ab94@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/4e3a18f0ab9424d47c9928068ad2a7ace5752e24
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.7.nix      | 174 +++++++++++++++
 pkgs/applications/radio/gnuradio/ais.nix      |  40 ----
 pkgs/applications/radio/gnuradio/default.nix  | 206 +++---------------
 pkgs/applications/radio/gnuradio/gsm.nix      |  39 ----
 pkgs/applications/radio/gnuradio/limesdr.nix  |  40 ----
 pkgs/applications/radio/gnuradio/nacl.nix     |  39 ----
 pkgs/applications/radio/gnuradio/osmosdr.nix  |  47 ----
 .../radio/gnuradio/plugins/ais.nix            |  40 ++++
 .../radio/gnuradio/plugins/gsm.nix            |  39 ++++
 .../radio/gnuradio/plugins/limesdr.nix        |  40 ++++
 .../radio/gnuradio/plugins/nacl.nix           |  39 ++++
 .../radio/gnuradio/plugins/osmosdr.nix        |  47 ++++
 .../radio/gnuradio/plugins/rds.nix            |  38 ++++
 pkgs/applications/radio/gnuradio/rds.nix      |  38 ----
 pkgs/applications/radio/gnuradio/wrapper.nix  |   3 +-
 pkgs/top-level/aliases.nix                    |  18 +-
 pkgs/top-level/all-packages.nix               |  10 +-
 17 files changed, 474 insertions(+), 423 deletions(-)
 create mode 100644 pkgs/applications/radio/gnuradio/3.7.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/ais.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/gsm.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/limesdr.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/nacl.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/osmosdr.nix
 create mode 100644 pkgs/applications/radio/gnuradio/plugins/ais.nix
 create mode 100644 pkgs/applications/radio/gnuradio/plugins/gsm.nix
 create mode 100644 pkgs/applications/radio/gnuradio/plugins/limesdr.nix
 create mode 100644 pkgs/applications/radio/gnuradio/plugins/nacl.nix
 create mode 100644 pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
 create mode 100644 pkgs/applications/radio/gnuradio/plugins/rds.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/rds.nix

diff --git a/pkgs/applications/radio/gnuradio/3.7.nix b/pkgs/applications/radio/gnuradio/3.7.nix
new file mode 100644
index 000000000000..c4237423ea4c
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/3.7.nix
@@ -0,0 +1,174 @@
+{ stdenv
+, fetchFromGitHub
+# Dependencies documented @ https://www.gnuradio.org/doc/doxygen-3.7/build_guide.html
+# => core dependencies
+, cmake
+, pkgconfig
+, orc # optional dependency for volk submodule
+# boost 1.7 should work as well
+, boost
+, cppunit
+# May be able to upgrade to swig3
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
+, enableComedi ? false
+, comedilib ? null # not yet packaged: https://github.com/NixOS/nixpkgs/pull/84243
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
+, cppzmq ? null # This is just for zmq.hpp - cpp compatibility headers
+, zeromq ? null
+}:
+
+let
+  inherit (stdenv.lib) optionals;
+  onOffBool = b: if b then "ON" else "OFF";
+in
+
+stdenv.mkDerivation rec {
+  pname = "gnuradio";
+  version = "3.7.14.0";
+
+  src = fetchFromGitHub {
+    owner = "gnuradio";
+    repo = "gnuradio";
+    rev = "v${version}";
+    sha256 = "1nh4f9dmygprlbqybd3j1byg9fsr6065n140mvc4b0v8qqygmhrc";
+    fetchSubmodules = true;
+  };
+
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
+  nativeBuildInputs = [
+    cmake
+    pkgconfig
+    cppunit
+    swig
+    orc
+  ]
+    ++ optionals (enableDoxygen) [ doxygen ]
+    # Python is still needed as a build time dep even if python-support is not installed
+    ++ optionals (!enablePython && !enableWxgui && !enableQtgui) [ pythonEnv ]
+  ;
+
+  buildInputs = [
+    boost
+  ]
+    ++ optionals (enableFft || enableFilter) [ fftw ]
+    ++ optionals (enablePython || enableWxgui || enableQtgui) [ pythonEnv ]
+    ++ optionals (enableZeromq) [ cppzmq zeromq ]
+    ++ optionals (enableVideoSdl) [ SDL ]
+    ++ optionals (enableUhd) [ uhd ]
+    ++ optionals (enableWavelet) [ gsl ]
+    ++ optionals (enableFcd) [ libusb1 ]
+    # we add libjack2 here unconditionally but support for it can be disabled with:
+    # gnuradio3_7.override { libjack2 = null; }
+    ++ optionals (enableAudio && stdenv.isLinux) [ alsaLib libjack2 ] 
+    ++ optionals (enableAudio && stdenv.isDarwin) [ CoreAudio ]
+    ++ optionals (enableQtgui) [ qt4 qwt ]
+    ++ optionals (enableComedi) [ comedilib ] # not yet packaged, see https://github.com/NixOS/nixpkgs/pull/84243
+  ;
+
+  enableParallelBuilding = true;
+
+  # checks fail due to error: `libgnuradio-runtime-..so: cannot open shared object file`
+  doCheck = false;
+
+  # Framework path needed for qwt6_qt4 but not qwt5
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
+    # TODO: Check if needed
+    # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
+  ;
+
+  # patching is done at the wrapper
+  dontPatchShebangs = true;
+
+  meta = with stdenv.lib; {
+    description = "Software Defined Radio (SDR) software";
+    longDescription = ''
+      GNU Radio is a free & open-source software development toolkit that
+      provides signal processing blocks to implement software radios. It can be
+      used with readily-available low-cost external RF hardware to create
+      software-defined radios, or without hardware in a simulation-like
+      environment. It is widely used in hobbyist, academic and commercial
+      environments to support both wireless communications research and
+      real-world radio systems.
+    '';
+    homepage = "https://www.gnuradio.org";
+    license = licenses.gpl3;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ bjornfor fpletz ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/ais.nix b/pkgs/applications/radio/gnuradio/ais.nix
deleted file mode 100644
index 30c2638a72f8..000000000000
--- a/pkgs/applications/radio/gnuradio/ais.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
-, makeWrapper, cppunit, gr-osmosdr
-, pythonSupport ? true, python, swig
-}:
-
-assert pythonSupport -> python != null && swig != null;
-
-stdenv.mkDerivation {
-  pname = "gr-ais";
-  version = "2015-12-20";
-
-  src = fetchFromGitHub {
-    owner = "bistromath";
-    repo = "gr-ais";
-    # Upstream PR: https://github.com/bistromath/gr-ais/commit/8502d0252a2a1a9b8d1a71795eaeb5d820684054
-    rev = "8502d0252a2a1a9b8d1a71795eaeb5d820684054";
-    sha256 = "1b9j0kc74cw12a7jv4lii77dgzqzg2s8ndzp4xmisxksgva1qfvh";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    cmake boost gnuradio makeWrapper cppunit gr-osmosdr
-  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
-
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Gnuradio block for ais";
-    homepage = "https://github.com/bistromath/gr-ais";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index c4237423ea4c..ccceaa30b043 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -1,174 +1,40 @@
-{ stdenv
-, fetchFromGitHub
-# Dependencies documented @ https://www.gnuradio.org/doc/doxygen-3.7/build_guide.html
-# => core dependencies
-, cmake
-, pkgconfig
-, orc # optional dependency for volk submodule
-# boost 1.7 should work as well
-, boost
-, cppunit
-# May be able to upgrade to swig3
-, swig
-, enableDoxygen ? false # docs
-, doxygen
-, python2
-, enablePython ? true
-, enableSphinx ? false # docs
-, enableRuntime ? true # needed for most features
-, enableCtrlport ? true
-, enableBlocks ? true
-, enableCompanion ? true
-# The following 3 usually go along together
-, enableFec ? true
-, enableFft ? true
-, enableFilter ? true
-, fftw ? null
-, enableAnalog ? true # needed for many other features
-, enableDigital ? true
-, enableDtv ? true
-, enableAtsc ? true
-, enableAudio ? true # needed for fcd
-, alsaLib ? null
-, libjack2 ? null
-, CoreAudio ? null # audio
-, enableComedi ? false
-, comedilib ? null # not yet packaged: https://github.com/NixOS/nixpkgs/pull/84243
-, enableChannels ? true
-, enableNoaa ? true
-, enablePager ? true
-, enableQtgui ? true
-, qt4 ? null
-, qwt ? null
-, enableTrellis ? true
-, enableUhd ? true
-, uhd ? null
-, enableUtils ? true # requires enablePython = true;
-, enableVideoSdl ? true
-, SDL ? null
-, enableVocoder ? true
-, enableFcd ? true
-, libusb1 ? null
-, enableWavelet ? true
-, gsl ? null
-, enableWxgui ? true
-, enableZeromq ? true
-, cppzmq ? null # This is just for zmq.hpp - cpp compatibility headers
-, zeromq ? null
-}:
-
-let
-  inherit (stdenv.lib) optionals;
-  onOffBool = b: if b then "ON" else "OFF";
-in
-
-stdenv.mkDerivation rec {
-  pname = "gnuradio";
-  version = "3.7.14.0";
-
-  src = fetchFromGitHub {
-    owner = "gnuradio";
-    repo = "gnuradio";
-    rev = "v${version}";
-    sha256 = "1nh4f9dmygprlbqybd3j1byg9fsr6065n140mvc4b0v8qqygmhrc";
-    fetchSubmodules = true;
+{ callPackage }:
+
+{
+  # All the defaults
+  connman = callPackage ./connman.nix { };
+
+  connmanFull = callPackage ./connman.nix {
+    # TODO: Why is this in `connmanFull` and not the default build? See TODO in
+    # nixos/modules/services/networking/connman.nix (near the assertions)
+    enableNetworkManager = true;
+    enableHh2serialGps = true;
+    enableL2tp = true;
+    enableIospm = true;
+    enableTist = true;
   };
 
-  pythonEnv = python2.withPackages(ps: with ps; [
-    Mako
-    six
-  ]
-    ++ optionals (enableSphinx) [ sphinx ]
-    ++ optionals (enableCompanion) [ lxml pygtk numpy cheetah ]
-    ++ optionals (enableQtgui) [ pyqt4 ]
-    ++ optionals (enableWxgui) [ wxPython ]
-  );
-
-  nativeBuildInputs = [
-    cmake
-    pkgconfig
-    cppunit
-    swig
-    orc
-  ]
-    ++ optionals (enableDoxygen) [ doxygen ]
-    # Python is still needed as a build time dep even if python-support is not installed
-    ++ optionals (!enablePython && !enableWxgui && !enableQtgui) [ pythonEnv ]
-  ;
-
-  buildInputs = [
-    boost
-  ]
-    ++ optionals (enableFft || enableFilter) [ fftw ]
-    ++ optionals (enablePython || enableWxgui || enableQtgui) [ pythonEnv ]
-    ++ optionals (enableZeromq) [ cppzmq zeromq ]
-    ++ optionals (enableVideoSdl) [ SDL ]
-    ++ optionals (enableUhd) [ uhd ]
-    ++ optionals (enableWavelet) [ gsl ]
-    ++ optionals (enableFcd) [ libusb1 ]
-    # we add libjack2 here unconditionally but support for it can be disabled with:
-    # gnuradio3_7.override { libjack2 = null; }
-    ++ optionals (enableAudio && stdenv.isLinux) [ alsaLib libjack2 ] 
-    ++ optionals (enableAudio && stdenv.isDarwin) [ CoreAudio ]
-    ++ optionals (enableQtgui) [ qt4 qwt ]
-    ++ optionals (enableComedi) [ comedilib ] # not yet packaged, see https://github.com/NixOS/nixpkgs/pull/84243
-  ;
-
-  enableParallelBuilding = true;
-
-  # checks fail due to error: `libgnuradio-runtime-..so: cannot open shared object file`
-  doCheck = false;
-
-  # Framework path needed for qwt6_qt4 but not qwt5
-  cmakeFlags = [
-    "-DENABLE_PYTHON=${onOffBool enablePython}"
-    "-DENABLE_GNURADIO_RUNTIME=${onOffBool enableRuntime}"
-    "-DENABLE_GR_CTRLPORT=${onOffBool enableCtrlport}"
-    "-DENABLE_GR_BLOCKS=${onOffBool enableBlocks}"
-    "-DENABLE_GRC=${onOffBool enableCompanion}"
-    "-DENABLE_GR_FEC=${onOffBool enableFec}"
-    "-DENABLE_GR_FFT=${onOffBool enableFft}"
-    "-DENABLE_GR_FILTER=${onOffBool enableFilter}"
-    "-DENABLE_GR_ANALOG=${onOffBool enableAnalog}"
-    "-DENABLE_GR_DIGITAL=${onOffBool enableDigital}"
-    "-DENABLE_GR_ATSC=${onOffBool enableAtsc}"
-    "-DENABLE_GR_AUDIO=${onOffBool enableAudio}"
-    "-DENABLE_GR_COMEDI=${onOffBool enableComedi}"
-    "-DENABLE_GR_CHANNELS=${onOffBool enableChannels}"
-    "-DENABLE_GR_NOAA=${onOffBool enableNoaa}"
-    "-DENABLE_GR_PAGER=${onOffBool enablePager}"
-    "-DENABLE_GR_QTGUI=${onOffBool enableQtgui}"
-    "-DENABLE_GR_TRELLIS=${onOffBool enableTrellis}"
-    "-DENABLE_GR_UHD=${onOffBool enableUhd}"
-    "-DENABLE_GR_UTILS=${onOffBool enableUtils}"
-    "-DENABLE_GR_VIDEO_SDL=${onOffBool enableVideoSdl}"
-    "-DENABLE_GR_VOCODER=${onOffBool enableVocoder}"
-    "-DENABLE_GR_FCD=${onOffBool enableFcd}"
-    "-DENABLE_GR_WAVELET=${onOffBool enableWavelet}"
-    "-DENABLE_GR_WXGUI=${onOffBool enableWxgui}"
-    "-DENABLE_GR_ZEROMQ=${onOffBool enableZeromq}"
-  ]
-    # TODO: Check if needed
-    # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
-  ;
-
-  # patching is done at the wrapper
-  dontPatchShebangs = true;
-
-  meta = with stdenv.lib; {
-    description = "Software Defined Radio (SDR) software";
-    longDescription = ''
-      GNU Radio is a free & open-source software development toolkit that
-      provides signal processing blocks to implement software radios. It can be
-      used with readily-available low-cost external RF hardware to create
-      software-defined radios, or without hardware in a simulation-like
-      environment. It is widely used in hobbyist, academic and commercial
-      environments to support both wireless communications research and
-      real-world radio systems.
-    '';
-    homepage = "https://www.gnuradio.org";
-    license = licenses.gpl3;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ bjornfor fpletz ];
+  connmanMinimal = callPackage ./connman.nix {
+    enableOpenconnect = false;
+    enableOpenvpn = false;
+    enableVpnc = false;
+    vpnc = false;
+    enablePolkit = false;
+    enablePptp = false;
+    enableLoopback = false;
+    # enableEthernet = false; # If disabled no ethernet connection can be performed
+    enableWireguard = false;
+    enableGadget = false;
+    # enableWifi = false; # If disabled no WiFi connection can be performed
+    enableBluetooth = false;
+    enableOfono = false;
+    enableDundee = false;
+    enablePacrunner = false;
+    enableNeard = false;
+    enableWispr = false;
+    enableTools = false;
+    enableStats = false;
+    enableClient = false;
+    # enableDatafiles = false; # If disabled, configuration and data files are not installed
   };
 }
diff --git a/pkgs/applications/radio/gnuradio/gsm.nix b/pkgs/applications/radio/gnuradio/gsm.nix
deleted file mode 100644
index e0b8d7dd44f7..000000000000
--- a/pkgs/applications/radio/gnuradio/gsm.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
-, makeWrapper, cppunit, libosmocore, gr-osmosdr
-, pythonSupport ? true, python, swig
-}:
-
-assert pythonSupport -> python != null && swig != null;
-
-stdenv.mkDerivation {
-  pname = "gr-gsm";
-  version = "2016-08-25";
-
-  src = fetchFromGitHub {
-    owner = "ptrkrysik";
-    repo = "gr-gsm";
-    rev = "3ca05e6914ef29eb536da5dbec323701fbc2050d";
-    sha256 = "13nnq927kpf91iqccr8db9ripy5czjl5jiyivizn6bia0bam2pvx";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    cmake boost gnuradio makeWrapper cppunit libosmocore gr-osmosdr
-  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
-
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:${gr-osmosdr}/lib/${python.libPrefix}/site-packages:$(toPythonPath "$out")
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Gnuradio block for gsm";
-    homepage = "https://github.com/ptrkrysik/gr-gsm";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/limesdr.nix b/pkgs/applications/radio/gnuradio/limesdr.nix
deleted file mode 100644
index 490caaaa7bea..000000000000
--- a/pkgs/applications/radio/gnuradio/limesdr.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
-, pythonSupport ? true, python, swig, limesuite
-} :
-
-assert pythonSupport -> python != null && swig != null;
-
-let
-  version = "2.0.0";
-
-in stdenv.mkDerivation {
-  pname = "gr-limesdr";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "myriadrf";
-    repo = "gr-limesdr";
-    rev = "v${version}";
-    sha256 = "0ldqvfwl0gil89l9s31fjf9d7ki0dk572i8vna336igfaz348ypq";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkgconfig
-  ] ++ stdenv.lib.optionals pythonSupport [ swig ];
-
-  buildInputs = [
-    boost gnuradio limesuite
-  ] ++ stdenv.lib.optionals pythonSupport [ python ];
-
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Gnuradio source and sink blocks for LimeSDR";
-    homepage = "https://wiki.myriadrf.org/Gr-limesdr_Plugin_for_GNURadio";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.markuskowa ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/nacl.nix b/pkgs/applications/radio/gnuradio/nacl.nix
deleted file mode 100644
index e3d851e2e14a..000000000000
--- a/pkgs/applications/radio/gnuradio/nacl.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio, uhd
-, makeWrapper, libsodium, cppunit
-, pythonSupport ? true, python, swig
-}:
-
-assert pythonSupport -> python != null && swig != null;
-
-stdenv.mkDerivation {
-  pname = "gr-nacl";
-  version = "2017-04-10";
-
-  src = fetchFromGitHub {
-    owner = "stwunsch";
-    repo = "gr-nacl";
-    rev = "15276bb0fcabf5fe4de4e58df3d579b5be0e9765";
-    sha256 = "018np0qlk61l7mlv3xxx5cj1rax8f1vqrsrch3higsl25yydbv7v";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    cmake boost gnuradio uhd makeWrapper libsodium cppunit
-  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
-
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Gnuradio block for encryption";
-    homepage = "https://github.com/stwunsch/gr-nacl";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/osmosdr.nix b/pkgs/applications/radio/gnuradio/osmosdr.nix
deleted file mode 100644
index 1078cf4df684..000000000000
--- a/pkgs/applications/radio/gnuradio/osmosdr.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv, fetchgit, cmake, pkgconfig, makeWrapper
-, boost
-, pythonSupport ? true, python, swig
-, airspy
-, gnuradio
-, hackrf
-, libbladeRF
-, rtl-sdr
-, soapysdr-with-plugins
-, uhd
-}:
-
-assert pythonSupport -> python != null && swig != null;
-
-stdenv.mkDerivation rec {
-  pname = "gr-osmosdr";
-  version = "0.1.5";
-
-  src = fetchgit {
-    url = "git://git.osmocom.org/gr-osmosdr";
-    rev = "v${version}";
-    sha256 = "0bf9bnc1c3c4yqqqgmg3nhygj6rcfmyk6pybi27f7461d2cw1drv";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    cmake makeWrapper boost
-    airspy gnuradio hackrf libbladeRF rtl-sdr uhd
-  ] ++ stdenv.lib.optionals stdenv.isLinux [ soapysdr-with-plugins ]
-    ++ stdenv.lib.optionals pythonSupport [ python swig ];
-
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Gnuradio block for OsmoSDR and rtl-sdr";
-    homepage = "https://sdr.osmocom.org/trac/wiki/GrOsmoSDR";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ bjornfor the-kenny ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/plugins/ais.nix b/pkgs/applications/radio/gnuradio/plugins/ais.nix
new file mode 100644
index 000000000000..30c2638a72f8
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/plugins/ais.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
+, makeWrapper, cppunit, gr-osmosdr
+, pythonSupport ? true, python, swig
+}:
+
+assert pythonSupport -> python != null && swig != null;
+
+stdenv.mkDerivation {
+  pname = "gr-ais";
+  version = "2015-12-20";
+
+  src = fetchFromGitHub {
+    owner = "bistromath";
+    repo = "gr-ais";
+    # Upstream PR: https://github.com/bistromath/gr-ais/commit/8502d0252a2a1a9b8d1a71795eaeb5d820684054
+    rev = "8502d0252a2a1a9b8d1a71795eaeb5d820684054";
+    sha256 = "1b9j0kc74cw12a7jv4lii77dgzqzg2s8ndzp4xmisxksgva1qfvh";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    cmake boost gnuradio makeWrapper cppunit gr-osmosdr
+  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Gnuradio block for ais";
+    homepage = "https://github.com/bistromath/gr-ais";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/plugins/gsm.nix b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
new file mode 100644
index 000000000000..e0b8d7dd44f7
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/plugins/gsm.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
+, makeWrapper, cppunit, libosmocore, gr-osmosdr
+, pythonSupport ? true, python, swig
+}:
+
+assert pythonSupport -> python != null && swig != null;
+
+stdenv.mkDerivation {
+  pname = "gr-gsm";
+  version = "2016-08-25";
+
+  src = fetchFromGitHub {
+    owner = "ptrkrysik";
+    repo = "gr-gsm";
+    rev = "3ca05e6914ef29eb536da5dbec323701fbc2050d";
+    sha256 = "13nnq927kpf91iqccr8db9ripy5czjl5jiyivizn6bia0bam2pvx";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    cmake boost gnuradio makeWrapper cppunit libosmocore gr-osmosdr
+  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:${gr-osmosdr}/lib/${python.libPrefix}/site-packages:$(toPythonPath "$out")
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Gnuradio block for gsm";
+    homepage = "https://github.com/ptrkrysik/gr-gsm";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
new file mode 100644
index 000000000000..490caaaa7bea
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
+, pythonSupport ? true, python, swig, limesuite
+} :
+
+assert pythonSupport -> python != null && swig != null;
+
+let
+  version = "2.0.0";
+
+in stdenv.mkDerivation {
+  pname = "gr-limesdr";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "myriadrf";
+    repo = "gr-limesdr";
+    rev = "v${version}";
+    sha256 = "0ldqvfwl0gil89l9s31fjf9d7ki0dk572i8vna336igfaz348ypq";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkgconfig
+  ] ++ stdenv.lib.optionals pythonSupport [ swig ];
+
+  buildInputs = [
+    boost gnuradio limesuite
+  ] ++ stdenv.lib.optionals pythonSupport [ python ];
+
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Gnuradio source and sink blocks for LimeSDR";
+    homepage = "https://wiki.myriadrf.org/Gr-limesdr_Plugin_for_GNURadio";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.markuskowa ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/plugins/nacl.nix b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
new file mode 100644
index 000000000000..e3d851e2e14a
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/plugins/nacl.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio, uhd
+, makeWrapper, libsodium, cppunit
+, pythonSupport ? true, python, swig
+}:
+
+assert pythonSupport -> python != null && swig != null;
+
+stdenv.mkDerivation {
+  pname = "gr-nacl";
+  version = "2017-04-10";
+
+  src = fetchFromGitHub {
+    owner = "stwunsch";
+    repo = "gr-nacl";
+    rev = "15276bb0fcabf5fe4de4e58df3d579b5be0e9765";
+    sha256 = "018np0qlk61l7mlv3xxx5cj1rax8f1vqrsrch3higsl25yydbv7v";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    cmake boost gnuradio uhd makeWrapper libsodium cppunit
+  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Gnuradio block for encryption";
+    homepage = "https://github.com/stwunsch/gr-nacl";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
new file mode 100644
index 000000000000..1078cf4df684
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchgit, cmake, pkgconfig, makeWrapper
+, boost
+, pythonSupport ? true, python, swig
+, airspy
+, gnuradio
+, hackrf
+, libbladeRF
+, rtl-sdr
+, soapysdr-with-plugins
+, uhd
+}:
+
+assert pythonSupport -> python != null && swig != null;
+
+stdenv.mkDerivation rec {
+  pname = "gr-osmosdr";
+  version = "0.1.5";
+
+  src = fetchgit {
+    url = "git://git.osmocom.org/gr-osmosdr";
+    rev = "v${version}";
+    sha256 = "0bf9bnc1c3c4yqqqgmg3nhygj6rcfmyk6pybi27f7461d2cw1drv";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    cmake makeWrapper boost
+    airspy gnuradio hackrf libbladeRF rtl-sdr uhd
+  ] ++ stdenv.lib.optionals stdenv.isLinux [ soapysdr-with-plugins ]
+    ++ stdenv.lib.optionals pythonSupport [ python swig ];
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Gnuradio block for OsmoSDR and rtl-sdr";
+    homepage = "https://sdr.osmocom.org/trac/wiki/GrOsmoSDR";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ bjornfor the-kenny ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/plugins/rds.nix b/pkgs/applications/radio/gnuradio/plugins/rds.nix
new file mode 100644
index 000000000000..1f8ed211ef29
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/plugins/rds.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
+, makeWrapper, pythonSupport ? true, python, swig
+}:
+
+assert pythonSupport -> python != null && swig != null;
+
+stdenv.mkDerivation rec {
+  pname = "gr-rds";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bastibl";
+    repo = "gr-rds";
+    rev = "v${version}";
+    sha256 = "0jkzchvw0ivcxsjhi1h0mf7k13araxf5m4wi5v9xdgqxvipjzqfy";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    cmake boost gnuradio makeWrapper
+  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Gnuradio block for radio data system";
+    homepage = "https://github.com/bastibl/gr-rds";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/applications/radio/gnuradio/rds.nix b/pkgs/applications/radio/gnuradio/rds.nix
deleted file mode 100644
index 1f8ed211ef29..000000000000
--- a/pkgs/applications/radio/gnuradio/rds.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, boost, gnuradio
-, makeWrapper, pythonSupport ? true, python, swig
-}:
-
-assert pythonSupport -> python != null && swig != null;
-
-stdenv.mkDerivation rec {
-  pname = "gr-rds";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "bastibl";
-    repo = "gr-rds";
-    rev = "v${version}";
-    sha256 = "0jkzchvw0ivcxsjhi1h0mf7k13araxf5m4wi5v9xdgqxvipjzqfy";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    cmake boost gnuradio makeWrapper
-  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];
-
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-        wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Gnuradio block for radio data system";
-    homepage = "https://github.com/bastibl/gr-rds";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index ffed3da03187..d951908272ed 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -1,4 +1,5 @@
-{ stdenv, gnuradio, makeWrapper, python, extraPackages ? [] }:
+{ symlinkJoin
+}:
 
 with { inherit (stdenv.lib) appendToName makeSearchPath; };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b56f921d0c2a..dafd27b158f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -158,12 +158,18 @@ mapAliases ({
   gnome-themes-standard = gnome-themes-extra; # added 2018-03-14
   gnome_doc_utils = gnome-doc-utils; # added 2018-02-25
   gnome_themes_standard = gnome-themes-standard; # added 2018-02-25
-  gnuradio-nacl = gr-nacl; # added 2019-05-27
-  gnuradio-gsm = gr-gsm; # added 2019-05-27
-  gnuradio-ais = gr-ais; # added 2019-05-27
-  gnuradio-limesdr = gr-limesdr; # added 2019-05-27
-  gnuradio-rds = gr-rds; # added 2019-05-27
-  gnuradio-osmosdr = gr-osmosdr; # added 2019-05-27
+  gnuradio-nacl = throw "Please use gnuradio.nacl"; # added 2020-04-04
+  gr-nacl = throw "Please use gnuradio.nacl"; # added 2020-04-04
+  gnuradio-gsm = throw "Please use gnuradio.gsm"; # added 2020-04-04
+  gr-gsm = throw "Please use gnuradio.gsm"; # added 2020-04-04
+  gnuradio-ais = throw "Please use gnuradio.ais"; # added 2020-04-04
+  gr-ais = throw "Please use gnuradio.ais"; # added 2020-04-04
+  gnuradio-limesdr = throw "Please use gnuradio.limesdr"; # added 2020-04-04
+  gr-limesdr = throw "Please use gnuradio.limesdr"; # added 2020-04-04
+  gnuradio-rds = throw "Please use gnuradio.rds"; # added 2020-04-04
+  gr-rds = throw "Please use gnuradio.rds"; # added 2020-04-04
+  gnuradio-osmosdr = throw "Please use gnuradio.osmosdr"; # added 2020-04-04
+  gr-osmosdr = throw "Please use gnuradio.osmosdr"; # added 2020-04-04
   gnustep-make = gnustep.make; # added 2016-7-6
   go-pup = pup; # added 2017-12-19
   gobjectIntrospection = gobject-introspection; # added 2018-12-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 880efc7f24b2..cb3d69f9bcdc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19283,11 +19283,15 @@ in
 
   gnss-sdr = callPackage ../applications/radio/gnss-sdr { boost=boost166; };
 
-  gnuradio-unwrapped = callPackage ../applications/radio/gnuradio {
+  inherit (callPackage ../applications/radio/gnuradio {
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
     fftw = fftwFloat;
-    qwt = qwt6_qt4;
-  };
+  })
+    gnuradio3_7
+    # Please use this one as a library
+    gnuradio3_7Minimal
+  ;
+  gnuradio = gnuradio3_7;
 
   grandorgue = callPackage ../applications/audio/grandorgue { };
 
