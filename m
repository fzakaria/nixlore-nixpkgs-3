From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/50] gnuradio3_8: init at 3.8.1.0
Date: Sun, 05 Apr 2020 21:49:39 +0000
Message-ID: <84401.patch.712561aa5f10@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/712561aa5f10bfe6112a1726a912585612a70d1f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.8.nix     | 177 +++++++++++++++++++
 pkgs/applications/radio/gnuradio/default.nix |  57 ++++++
 pkgs/top-level/all-packages.nix              |  10 +-
 3 files changed, 243 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/radio/gnuradio/3.8.nix

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
new file mode 100644
index 000000000000..1ed921f207e0
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -0,0 +1,177 @@
+{ stdenv
+, fetchFromGitHub
+# Dependencies documented @ https://www.gnuradio.org/doc/doxygen-v3.8.1.0/build_guide.html
+# => core dependencies
+, cmake
+, pkgconfig
+, orc # optional dependency for volk submodule
+# boost 1.7 should work as well
+, boost
+, cppunit
+, log4cpp
+, mpir
+# May be able to upgrade to swig3
+, swig
+, enableDoxygen ? false # docs
+, doxygen
+, python3
+, enablePython ? true
+, enableSphinx ? false # docs
+, enableRuntime ? true # needed for most features
+, enableCtrlport ? true
+, enableBlocks ? true
+, enableCompanion ? true
+, gtk3 ? null
+, cairo ? null
+, pango ? null
+, gobject-introspection ? null
+# The following 3 usually go along together
+, enableFec ? true
+, enableFft ? true
+, enableFilter ? true
+, fftwFloat ? null
+, enableAnalog ? true # needed for many other features
+, enableDigital ? true
+, enableDtv ? true
+, enableAudio ? true
+, alsaLib ? null
+, libjack2 ? null
+, CoreAudio ? null # audio
+, enableChannels ? true
+, enableQtgui ? true
+, qt5 ? null
+, qwt6 ? null
+, enableTrellis ? true
+, enableUhd ? true
+, uhd ? null
+, enableUtils ? true # requires enablePython = true;
+, enableModtool ? true # requires enablePython = true;
+, enableVideoSdl ? true
+, SDL ? null
+, enableVocoder ? true
+, enableWavelet ? true
+, gsl ? null
+, enableZeromq ? true
+, cppzmq ? null # This is just for zmq.hpp - cpp compatibility headers
+, zeromq ? null
+}:
+
+let
+  inherit (stdenv.lib) optionals;
+  onOffBool = b: if b then "ON" else "OFF";
+  pythonEnvInputs = with python3.pkgs; [
+    Mako
+    six
+  ]
+    ++ optionals (enableSphinx) [ sphinx ]
+    ++ optionals (enableCompanion) [ pyyaml numpy pygobject3 ]
+    ++ optionals (enableQtgui) [ pyqt5 ]
+    ++ optionals (enableModtool) [ click click-plugins ]
+  ;
+in
+
+stdenv.mkDerivation rec {
+  pname = "gnuradio";
+  version = "3.8.1.0";
+
+  src = fetchFromGitHub {
+    owner = "gnuradio";
+    repo = "gnuradio";
+    rev = "v${version}";
+    sha256 = "1pza788md9kawf714pbg9kwrqza8zqdn6b83r31v0mknq57ypmqn";
+    fetchSubmodules = true;
+  };
+
+  pythonEnv = python3.withPackages(ps: pythonEnvInputs );
+  passthru = {
+    inherit pythonEnvInputs;
+    inherit pythonEnv;
+    # not sure if this is the best name for this property - but it's here to
+    # signal plugins that they are compiling against 3.8
+    branch = "3.8";
+  };
+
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
+    ++ optionals (!enablePython && !enableQtgui) [ pythonEnv ]
+  ;
+
+  buildInputs = [
+    boost
+    log4cpp # for volk
+    mpir
+  ]
+    ++ optionals (enableFft || enableFilter) [ fftwFloat ]
+    ++ optionals (enableCompanion) [ gtk3 gobject-introspection pango cairo ]
+    ++ optionals (enablePython || enableQtgui) [ pythonEnv ]
+    ++ optionals (enableZeromq) [ cppzmq zeromq ]
+    ++ optionals (enableVideoSdl) [ SDL ]
+    ++ optionals (enableUhd) [ uhd ]
+    ++ optionals (enableWavelet) [ gsl ]
+    # we add libjack2 here unconditionally but support for it can be disabled with:
+    # gnuradio3_7.override { libjack2 = null; }
+    ++ optionals (enableAudio && stdenv.isLinux) [ alsaLib libjack2 ] 
+    ++ optionals (enableAudio && stdenv.isDarwin) [ CoreAudio ]
+    ++ optionals (enableQtgui) [ qt5.qtbase qwt6 ]
+  ;
+
+  enableParallelBuilding = true;
+
+  # checks fail due to error: `libgnuradio-runtime-..so: cannot open shared object file`
+  doCheck = false;
+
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
+    "-DENABLE_GR_AUDIO=${onOffBool enableAudio}"
+    "-DENABLE_GR_CHANNELS=${onOffBool enableChannels}"
+    "-DENABLE_GR_QTGUI=${onOffBool enableQtgui}"
+    "-DENABLE_GR_TRELLIS=${onOffBool enableTrellis}"
+    "-DENABLE_GR_UHD=${onOffBool enableUhd}"
+    "-DENABLE_GR_UTILS=${onOffBool enableUtils}"
+    "-DENABLE_GR_MODTOOL=${onOffBool enableModtool}"
+    "-DENABLE_GR_VIDEO_SDL=${onOffBool enableVideoSdl}"
+    "-DENABLE_GR_VOCODER=${onOffBool enableVocoder}"
+    "-DENABLE_GR_WAVELET=${onOffBool enableWavelet}"
+    "-DENABLE_GR_ZEROMQ=${onOffBool enableZeromq}"
+  ]
+    # TODO: Check if needed
+    # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt6}/lib" ];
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
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 6bee817ec713..bf8e6c12fe18 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -6,6 +6,8 @@
 }:
 
 rec {
+  ### 3.7 ###
+
   # All the defaults
   unwrapped3_7 = callPackage ./3.7.nix { };
   # includes documentation
@@ -14,6 +16,7 @@ rec {
     enableDoxygen = true;
     enableComedi = true;
   };
+  # no gui components
   unwrapped3_7-no-gui = callPackage ./3.7.nix {
     enablePython = false;
     enableCompanion = false;
@@ -48,4 +51,58 @@ rec {
     limesdr = callPackage ./plugins/limesdr.nix { gnuradio = unwrapped3_7; };
     osmosdr = callPackage ./plugins/osmosdr.nix { gnuradio = unwrapped3_7; };
   };
+
+  ### 3.8 ###
+
+  # All the defaults
+  unwrapped3_8 = callPackage ./3.8.nix { };
+  # no gui components
+  unwrapped3_8-no-gui = callPackage ./3.8.nix {
+    enablePython = false;
+    enableCompanion = false;
+    enableQtgui = false;
+    enableUtils = false;
+  };
+  # includes documentation
+  unwrapped3_8-full = callPackage ./3.8.nix {
+    enableSphinx = true;
+    enableDoxygen = true;
+  };
+  # To be used as a library - no gui components are installed
+  gnuradio3_8-no-gui = unwrapped3_8-no-gui;
+  gnuradio3_8 = callPackage ./wrapper.nix {
+    plugins = plugins3_8;
+    unwrapped = unwrapped3_8;
+    python = python3;
+  };
+  gnuradio3_8-full = callPackage ./wrapper.nix {
+    plugins = plugins3_8;
+    unwrapped = unwrapped3_8-full;
+    python = python3;
+    extraPaths = [
+      # The only plugins building against 3.8
+      plugins3_8.limesdr
+      plugins3_8.osmosdr
+      plugins3_8.rds
+    ];
+  };
+  gnuradio3_8-with-packages = callPackage ./wrapper.nix {
+    plugins = plugins3_8;
+    unwrapped = unwrapped3_8;
+    python = python2;
+    extraPaths = [
+      # The only plugins building against 3.8
+      plugins3_8.limesdr
+      plugins3_8.osmosdr
+      plugins3_8.rds
+    ];
+  };
+  plugins3_8 = rec {
+    ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_8; gr-osmosdr = osmosdr;};
+    gsm = callPackage ./plugins/gsm.nix { gnuradio = unwrapped3_8; gr-osmosdr = osmosdr;};
+    rds = callPackage ./plugins/rds.nix { gnuradio = unwrapped3_8; };
+    nacl = callPackage ./plugins/nacl.nix { gnuradio = unwrapped3_8; };
+    limesdr = callPackage ./plugins/limesdr.nix { gnuradio = unwrapped3_8; };
+    osmosdr = callPackage ./plugins/osmosdr.nix { gnuradio = unwrapped3_8; };
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fac0e094c97..285d42f8edaf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19296,12 +19296,20 @@ in
   inherit (callPackage ../applications/radio/gnuradio {
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
   })
+    ### 3.7 ###
     # wrapped versions
     gnuradio3_7
     gnuradio3_7-full
     gnuradio3_7-with-packages # with all available plugins wrapped as well
-    # Please use this one as a library
+    # Please use these as a libraries
     gnuradio3_7-no-gui
+    ### 3.8 ###
+    # wrapped versions
+    gnuradio3_8
+    gnuradio3_8-full
+    gnuradio3_8-with-packages # with all available plugins wrapped as well
+    # Please use these as a libraries
+    gnuradio3_8-no-gui
   ;
   # for backwards compatibility
   gnuradio = gnuradio3_7;
