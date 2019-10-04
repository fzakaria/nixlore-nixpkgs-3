From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL2_mixer: update dependencies
Date: Fri, 04 Oct 2019 22:51:46 +0000
Message-ID: <70421.patch.d5b537e8c730@nixpkgs.nixlore.dev>
In-Reply-To: <70421@nixpkgs.nixlore.dev>
References: <70421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70421/commits/d5b537e8c730cd94b26a0e27c2c59016f796c3f5
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also force all libraries to be linked during build.
---
 .../libraries/SDL2_mixer/default.nix          | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/SDL2_mixer/default.nix b/pkgs/development/libraries/SDL2_mixer/default.nix
index 826cf793cd2e..4999c6f41c1e 100644
--- a/pkgs/development/libraries/SDL2_mixer/default.nix
+++ b/pkgs/development/libraries/SDL2_mixer/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, lib, fetchurl, autoreconfHook, pkgconfig, which
-, SDL2, libogg, libvorbis, smpeg2, flac, libmodplug
-, CoreServices, AudioUnit, AudioToolbox
-, enableNativeMidi ? false, fluidsynth ? null }:
+{ stdenv, lib, fetchurl, pkgconfig, which
+, SDL2, libogg, libvorbis, flac, libmodplug
+, mpg123, opusfile, fluidsynth
+, CoreServices, AudioUnit, AudioToolbox }:
 
 stdenv.mkDerivation rec {
   pname = "SDL2_mixer";
@@ -12,19 +12,20 @@ stdenv.mkDerivation rec {
     sha256 = "0694vsz5bjkcdgfdra6x9fq8vpzrl8m6q96gh58df7065hw5mkxl";
   };
 
-  preAutoreconf = ''
-    aclocal
-  '';
-
-  nativeBuildInputs = [ autoreconfHook pkgconfig which ];
+  nativeBuildInputs = [ pkgconfig which ];
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices AudioUnit AudioToolbox ];
 
-  propagatedBuildInputs = [ SDL2 libogg libvorbis fluidsynth smpeg2 flac libmodplug ];
+  propagatedBuildInputs = [ SDL2 libogg libvorbis fluidsynth flac libmodplug mpg123 opusfile ];
 
-  configureFlags = [ "--disable-music-ogg-shared" ]
-    ++ lib.optional enableNativeMidi "--enable-music-native-midi-gpl"
-    ++ lib.optionals stdenv.isDarwin [ "--disable-sdltest" "--disable-smpegtest" ];
+  configureFlags =
+    [ "--disable-music-ogg-shared"
+      "--disable-music-flac-shared"
+      "--disable-music-mod-modplug-shared"
+      "--disable-music-mp3-mpg123-shared"
+      "--disable-music-opus-shared"
+      "--disable-music-midi-fluidsynth-shared"
+    ] ++ lib.optionals stdenv.isDarwin [ "--disable-sdltest" "--disable-smpegtest" ];
 
   meta = with stdenv.lib; {
     description = "SDL multi-channel audio mixer library";
