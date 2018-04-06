From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jack2: Refactor lib-prefixed to multi-output
Date: Fri, 06 Apr 2018 01:31:50 +0000
Message-ID: <38494.patch.1596d7f3f6b0@nixpkgs.nixlore.dev>
In-Reply-To: <38494@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494/commits/1596d7f3f6b040cb38dacc6f095fffc9ac76b3f0
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 29 +++++++++++++++--------------
 pkgs/top-level/all-packages.nix |  5 +++--
 2 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 52b0abc48a7a..5502e77a02ca 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -1,11 +1,10 @@
 { stdenv, fetchFromGitHub, pkgconfig, python2Packages, makeWrapper
 , bash, libsamplerate, libsndfile, readline, eigen, celt
+, dbus, libffado, alsaLib, libopus
 # Darwin Dependencies
 , aften, AudioToolbox, CoreAudio, CoreFoundation
 
 # Optional Dependencies
-, dbus ? null, libffado ? null, alsaLib ? null
-, libopus ? null
 , darwin
 
 # Extra options
@@ -17,12 +16,10 @@ let
   inherit (python2Packages) python dbus-python;
   shouldUsePkg = pkg: if pkg != null && pkg.meta.available then pkg else null;
 
-  libOnly = prefix == "lib";
-
   optDbus = if stdenv.isDarwin then null else shouldUsePkg dbus;
-  optPythonDBus = if libOnly then null else shouldUsePkg dbus-python;
-  optLibffado = if libOnly then null else shouldUsePkg libffado;
-  optAlsaLib = if libOnly then null else shouldUsePkg alsaLib;
+  optPythonDBus = shouldUsePkg dbus-python;
+  optLibffado = shouldUsePkg libffado;
+  optAlsaLib =  shouldUsePkg alsaLib;
   optLibopus = shouldUsePkg libopus;
 in
 stdenv.mkDerivation rec {
@@ -36,6 +33,8 @@ stdenv.mkDerivation rec {
     sha256 = "0ynpyn0l77m94b50g7ysl795nvam3ra65wx5zb46nxspgbf6wnkh";
   };
 
+  outputs = [ "out" "bin" "dev"];
+
   nativeBuildInputs = [ pkgconfig python makeWrapper ];
   buildInputs = [ libsamplerate libsndfile readline eigen celt
     optDbus optPythonDBus optLibffado optAlsaLib optLibopus
@@ -59,7 +58,8 @@ stdenv.mkDerivation rec {
   configurePhase = ''
     runHook preConfigure
 
-    python waf configure --prefix=$out \
+    python waf configure --prefix=$bin \
+      --libdir=$out/lib \
       ${optionalString (optDbus != null) "--dbus"} \
       --classic \
       ${optionalString (optLibffado != null) "--firewire"} \
@@ -75,12 +75,13 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     python waf install
-  '' + (if libOnly then ''
-    rm -rf $out/{bin,share}
-    rm -rf $out/lib/{jack,libjacknet*,libjackserver*}
-  '' else ''
-    wrapProgram $out/bin/jack_control --set PYTHONPATH $PYTHONPATH
-  '');
+    
+    # Move drivers from $out to $bin
+    mkdir -p $bin/lib/jack && mv $out/lib/jack $bin/lib/jack
+    wrapProgram $bin/bin/jackd --set JACK_DRIVER_DIR $bin/lib/jack
+    wrapProgram $bin/bin/jackdbus --set JACK_DRIVER_DIR $bin/lib/jack
+    wrapProgram $bin/bin/jack_control --set PYTHONPATH $PYTHONPATH
+  '';
 
   meta = {
     description = "JACK audio connection kit, version 2 with jackdbus";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c28ad42c4fb4..4e0d590f648c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20480,11 +20480,12 @@ with pkgs;
   # using the new configuration style proposal which is unstable
   jack1 = callPackage ../misc/jackaudio/jack1.nix { };
 
-  jack2Full = callPackage ../misc/jackaudio {
+  jack2 = callPackage ../misc/jackaudio {
     libopus = libopus.override { withCustomModes = true; };
     inherit (darwin.apple_sdk.frameworks) AudioToolbox CoreAudio CoreFoundation;
   };
-  libjack2 = jack2Full.override { prefix = "lib"; };
+  libjack2 = jack2;
+  jack2Full = jack2;
 
   keynav = callPackage ../tools/X11/keynav { };
 
