From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mixxx: qt4 -> qt5
Date: Sun, 31 Dec 2017 09:46:40 +0000
Message-ID: <33239.patch.d47a9408e7fb@nixpkgs.nixlore.dev>
In-Reply-To: <33239@nixpkgs.nixlore.dev>
References: <33239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33239/commits/d47a9408e7fba39fa3deb4a36a4592248decb9f9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mixxx/default.nix | 37 ++++++++++++++++-------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index 6d353344b07f..08943ca196aa 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -1,6 +1,8 @@
-{ stdenv, fetchurl, chromaprint, fetchpatch, fftw, flac, libid3tag, libmad
-, libopus, libshout, libsndfile, libusb1, libvorbis, pkgconfig
-, portaudio, portmidi, protobuf, qt4, rubberband, scons, sqlite
+{ stdenv, fetchFromGitHub, fetchpatch, pkgconfig, scons
+, qtbase, qttools, qtscript, qtsvg, qtxmlpatterns
+, chromaprint, fftw, flac, libid3tag, libmad
+, libopus, libshout, libsndfile, libusb1, libvorbis, mesa
+, portaudio, portmidi, protobuf, rubberband, sqlite
 , taglib, vampSDK
 }:
 
@@ -8,9 +10,11 @@ stdenv.mkDerivation rec {
   name = "mixxx-${version}";
   version = "2.0.0";
 
-  src = fetchurl {
-    url = "http://downloads.mixxx.org/${name}/${name}-src.tar.gz";
-    sha256 = "0vb71w1yq0xwwsclrn2jj9bk8w4n14rfv5c0aw46c11mp8xz7f71";
+  src = fetchFromGitHub {
+    owner = "mixxxdj";
+    repo = "mixxx";
+    rev = "release-${version}";
+    sha256 = "0pipmkv5fig2pajlh5nnmxyfil7mv5l86cw6rh8jbkcr9hman9bp";
   };
 
   patches = [
@@ -27,35 +31,46 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     chromaprint fftw flac libid3tag libmad libopus libshout libsndfile
-    libusb1 libvorbis pkgconfig portaudio portmidi protobuf qt4
-    rubberband scons sqlite taglib vampSDK
+    libusb1 libvorbis mesa portaudio portmidi protobuf
+    rubberband sqlite taglib vampSDK
+    qtbase qtscript qtsvg qtxmlpatterns
   ];
 
+  nativeBuildInputs = [
+    pkgconfig qttools scons
+  ];
+
+  enableParallelBuilding = true;
+
   sconsFlags = [
     "build=release"
-    "qtdir=${qt4}"
+    "qt5=1"
   ];
 
   buildPhase = ''
     runHook preBuild
+
     mkdir -p "$out"
     scons \
       -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES \
       $sconsFlags "prefix=$out"
+
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
+
     scons $sconsFlags "prefix=$out" install
+
     runHook postInstall
   '';
 
   meta = with stdenv.lib; {
-    homepage = https://mixxx.org;
     description = "Digital DJ mixing software";
+    homepage = https://mixxx.org;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.aszlig maintainers.goibhniu ];
+    maintainers = with maintainers; [ aszlig goibhniu ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 547e0704d398..5232a1a8a215 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15904,7 +15904,7 @@ with pkgs;
 
   mirage = callPackage ../applications/graphics/mirage { };
 
-  mixxx = callPackage ../applications/audio/mixxx {
+  mixxx = libsForQt5.callPackage ../applications/audio/mixxx {
     inherit (vamp) vampSDK;
   };
 
