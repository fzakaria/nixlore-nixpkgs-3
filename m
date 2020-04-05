From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/50] qradiolink: update deps and mark as broken
Date: Sun, 05 Apr 2020 21:49:32 +0000
Message-ID: <84401.patch.aed89379f3cb@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/aed89379f3cbd9676cb7871f932327d603f7b173
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/radio/qradiolink/default.nix | 25 ++++++++++++-------
 pkgs/top-level/all-packages.nix               | 10 +++++++-
 2 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
index 090be035a3b2..267d2927e892 100644
--- a/pkgs/applications/radio/qradiolink/default.nix
+++ b/pkgs/applications/radio/qradiolink/default.nix
@@ -1,18 +1,19 @@
 { stdenv
 , fetchFromGitHub
+, pkg-config
+, qmake
+, qtmultimedia
+, libsndfile
+, libftdi
 , alsaLib
 , boost
-, qt4
 , libpulseaudio
 , codec2
 , libconfig
 , gnuradio
-, gr-osmosdr
-, gsm
 , libopus
 , libjpeg
 , protobuf
-, qwt
 , speex
 } :
 
@@ -27,6 +28,11 @@ stdenv.mkDerivation rec {
     sha256 = "11r93i7w3a3iaamlj7bis57qk7p74iq7ffcbmi89ac3mcf425csj";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+  ];
+
   preBuild = ''
     cd ext
     protoc --cpp_out=. Mumble.proto
@@ -41,20 +47,19 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    qt4
+    gnuradio
+    qtmultimedia
+    libsndfile
+    libftdi
     alsaLib
     boost
     libpulseaudio
     codec2
     libconfig
-    gsm
-    gnuradio
-    gr-osmosdr
     libopus
     libjpeg
     protobuf
     speex
-    qwt
   ];
 
   enableParallelBuilding = true;
@@ -63,6 +68,8 @@ stdenv.mkDerivation rec {
     description = "SDR transceiver application for analog and digital modes";
     homepage = "http://qradiolink.org/";
     license = licenses.agpl3;
+    # See https://github.com/qradiolink/qradiolink/issues/67
+    broken = true;
     maintainers = [ maintainers.markuskowa ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbf09c5009fb..a73c6fab31e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14221,7 +14221,15 @@ in
 
   lvtk = callPackage ../development/libraries/audio/lvtk { };
 
-  qradiolink = callPackage ../applications/radio/qradiolink { };
+  qradiolink = qt5.callPackage ../applications/radio/qradiolink {
+    # Doesn't support yet gnuradio3_8, see https://github.com/qradiolink/qradiolink/pull/65
+    gnuradio = (callPackage ../applications/radio/gnuradio/wrapper.nix {
+      plugins = gnuradio3_7.plugins;
+      extraPaths = [ gnuradio3_7.plugins.osmosdr ];
+      unwrapped = gnuradio3_7-no-gui;
+      python = python2;
+    });
+  };
 
   qrupdate = callPackage ../development/libraries/qrupdate { };
 
