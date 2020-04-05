From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/50] gnuradio: make wrapper actually work
Date: Sun, 05 Apr 2020 21:49:00 +0000
Message-ID: <84401.patch.18af7a967fd9@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/18af7a967fd9e22dcd5b4e626435d06f0ed6e094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.7.nix     | 34 +++++-----
 pkgs/applications/radio/gnuradio/default.nix | 65 +++++++++-----------
 pkgs/applications/radio/gnuradio/wrapper.nix | 46 +++++++++-----
 pkgs/top-level/all-packages.nix              |  7 ++-
 4 files changed, 84 insertions(+), 68 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.7.nix b/pkgs/applications/radio/gnuradio/3.7.nix
index c4237423ea4c..dc67aae772a0 100644
--- a/pkgs/applications/radio/gnuradio/3.7.nix
+++ b/pkgs/applications/radio/gnuradio/3.7.nix
@@ -23,7 +23,7 @@
 , enableFec ? true
 , enableFft ? true
 , enableFilter ? true
-, fftw ? null
+, fftwFloat ? null
 , enableAnalog ? true # needed for many other features
 , enableDigital ? true
 , enableDtv ? true
@@ -39,7 +39,7 @@
 , enablePager ? true
 , enableQtgui ? true
 , qt4 ? null
-, qwt ? null
+, qwt6_qt4 ? null
 , enableTrellis ? true
 , enableUhd ? true
 , uhd ? null
@@ -60,6 +60,15 @@
 let
   inherit (stdenv.lib) optionals;
   onOffBool = b: if b then "ON" else "OFF";
+  pythonEnvInputs = with python2.pkgs; [
+    Mako
+    six
+  ]
+    ++ optionals (enableSphinx) [ sphinx ]
+    ++ optionals (enableCompanion) [ lxml pygtk numpy cheetah ]
+    ++ optionals (enableQtgui) [ pyqt4 ]
+    ++ optionals (enableWxgui) [ wxPython ]
+  ;
 in
 
 stdenv.mkDerivation rec {
@@ -74,15 +83,12 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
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
+  pythonEnv = python2.withPackages(ps: pythonEnvInputs );
+  passthru = {
+    inherit pythonEnvInputs;
+    inherit pythonEnv;
+  };
+
 
   nativeBuildInputs = [
     cmake
@@ -99,7 +105,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost
   ]
-    ++ optionals (enableFft || enableFilter) [ fftw ]
+    ++ optionals (enableFft || enableFilter) [ fftwFloat ]
     ++ optionals (enablePython || enableWxgui || enableQtgui) [ pythonEnv ]
     ++ optionals (enableZeromq) [ cppzmq zeromq ]
     ++ optionals (enableVideoSdl) [ SDL ]
@@ -110,7 +116,7 @@ stdenv.mkDerivation rec {
     # gnuradio3_7.override { libjack2 = null; }
     ++ optionals (enableAudio && stdenv.isLinux) [ alsaLib libjack2 ] 
     ++ optionals (enableAudio && stdenv.isDarwin) [ CoreAudio ]
-    ++ optionals (enableQtgui) [ qt4 qwt ]
+    ++ optionals (enableQtgui) [ qt4 qwt6_qt4 ]
     ++ optionals (enableComedi) [ comedilib ] # not yet packaged, see https://github.com/NixOS/nixpkgs/pull/84243
   ;
 
@@ -149,7 +155,7 @@ stdenv.mkDerivation rec {
     "-DENABLE_GR_ZEROMQ=${onOffBool enableZeromq}"
   ]
     # TODO: Check if needed
-    # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
+    # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt6_qt4}/lib" ];
   ;
 
   # patching is done at the wrapper
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index ccceaa30b043..274eb3d1def8 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -1,40 +1,35 @@
-{ callPackage }:
+{ callPackage
+, CoreAudio
+, python2
+, python3
+}:
 
-{
+rec {
   # All the defaults
-  connman = callPackage ./connman.nix { };
-
-  connmanFull = callPackage ./connman.nix {
-    # TODO: Why is this in `connmanFull` and not the default build? See TODO in
-    # nixos/modules/services/networking/connman.nix (near the assertions)
-    enableNetworkManager = true;
-    enableHh2serialGps = true;
-    enableL2tp = true;
-    enableIospm = true;
-    enableTist = true;
+  unwrapped3_7 = callPackage ./3.7.nix { };
+  # includes documentation
+  unwrapped3_7-full = callPackage ./3.7.nix {
+    enableSphinx = true;
+    enableDoxygen = true;
+    enableComedi = true;
   };
-
-  connmanMinimal = callPackage ./connman.nix {
-    enableOpenconnect = false;
-    enableOpenvpn = false;
-    enableVpnc = false;
-    vpnc = false;
-    enablePolkit = false;
-    enablePptp = false;
-    enableLoopback = false;
-    # enableEthernet = false; # If disabled no ethernet connection can be performed
-    enableWireguard = false;
-    enableGadget = false;
-    # enableWifi = false; # If disabled no WiFi connection can be performed
-    enableBluetooth = false;
-    enableOfono = false;
-    enableDundee = false;
-    enablePacrunner = false;
-    enableNeard = false;
-    enableWispr = false;
-    enableTools = false;
-    enableStats = false;
-    enableClient = false;
-    # enableDatafiles = false; # If disabled, configuration and data files are not installed
+  unwrapped3_7-no-gui = callPackage ./3.7.nix {
+    enablePython = false;
+    enableCompanion = false;
+    enableQtgui = false;
+    enableWxgui = false;
+    enableUtils = false;
+  };
+  # To be used as a library - no gui components are installed
+  gnuradio3_7-no-gui = unwrapped3_7-no-gui;
+  gnuradio3_7 = callPackage ./wrapper.nix {
+    unwrapped = unwrapped3_7;
+    python = python2;
+  };
+  gnuradio3_7-with-packages = callPackage ./wrapper.nix {
+    unwrapped = unwrapped3_7;
+    python = python2;
+    # TODO
+    # extraPackages = []
   };
 }
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index d951908272ed..61a20572e72b 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -1,25 +1,37 @@
 { symlinkJoin
+, unwrapped
+, makeWrapper
+, python
 }:
 
-with { inherit (stdenv.lib) appendToName makeSearchPath; };
+symlinkJoin rec {
+  name = "${unwrapped.name}-wrapped";
+  paths = [ unwrapped ];
+  # TODO:
+  # Try to build unwrapped with propagatedBuildInputs = [ pythonEnv ] and test
+  # if the unwrapped.pythonEnv is still not different then this pythonEnv
+  # This is the real environment that'll be when shebanging the scripts
+  pythonEnv = python.buildEnv.override { 
+    extraLibs = unwrapped.pythonEnvInputs;
+    postBuild = ''
+      ln -s ${unwrapped}/${python.sitePackages}/* -t $out/${python.sitePackages}
+    '';
+  };
+  nativeBuildInputs = [ makeWrapper pythonEnv ];
+  passthru = {
+    inherit unwrapped;
+  };
 
-stdenv.mkDerivation {
-  name = (appendToName "with-packages" gnuradio).name;
-  buildInputs = [ makeWrapper python ];
-
-  buildCommand = ''
-    mkdir -p $out/bin
-    ln -s "${gnuradio}"/bin/* $out/bin/
-
-    for file in $(find -L $out/bin -type f); do
-        if test -x "$(readlink -f "$file")"; then
-            wrapProgram "$file" \
-                --prefix PYTHONPATH : ${stdenv.lib.concatStringsSep ":"
-                                         (map (path: "$(toPythonPath ${path})") extraPackages)} \
-                --prefix GRC_BLOCKS_PATH : ${makeSearchPath "share/gnuradio/grc/blocks" extraPackages}
-        fi
+  postBuild = ''
+    echo unwrapped python ${unwrapped.pythonEnv}
+    echo our python is ${pythonEnv}
+    for bin in $out/bin/*; do
+      cp -L "$bin" $bin.tmp
+      sed -i s,${unwrapped.pythonEnv},${pythonEnv},g "$bin".tmp
+      patchShebangs $bin.tmp
+      mv -f $bin.tmp $bin
     done
   '';
 
-  inherit (gnuradio) meta;
+  inherit (unwrapped) meta;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb3d69f9bcdc..d62d8d0df0ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19285,13 +19285,16 @@ in
 
   inherit (callPackage ../applications/radio/gnuradio {
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
-    fftw = fftwFloat;
   })
+    # wrapped versions
     gnuradio3_7
+    gnuradio3_7-full
     # Please use this one as a library
-    gnuradio3_7Minimal
+    gnuradio3_7-no-gui
   ;
+  # for backwards compatibility
   gnuradio = gnuradio3_7;
+  gnuradio-with-packages = gnuradio3_7-with-packages;
 
   grandorgue = callPackage ../applications/audio/grandorgue { };
 
