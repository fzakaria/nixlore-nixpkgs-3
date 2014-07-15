From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer : add option to enable FluidSynth for playing MIDIs with SF2s
Date: Tue, 15 Jul 2014 19:05:35 +0000
Message-ID: <3288.patch.775cf4ca10fd@nixpkgs.nixlore.dev>
In-Reply-To: <3288@nixpkgs.nixlore.dev>
References: <3288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3288/commits/775cf4ca10fdc6f085f885d8f2a0d3a087810431
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL_mixer/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/SDL_mixer/default.nix b/pkgs/development/libraries/SDL_mixer/default.nix
index f5b40daaf68c..f39ed3cf30b4 100644
--- a/pkgs/development/libraries/SDL_mixer/default.nix
+++ b/pkgs/development/libraries/SDL_mixer/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, SDL, libogg, libvorbis, enableNativeMidi ? false }:
+{ stdenv, fetchurl, SDL, libogg, libvorbis, enableNativeMidi ? false, enableFluidSynth ? false, fluidsynth ? null }:
+
+assert enableFluidSynth -> fluidsynth != null;
 
 stdenv.mkDerivation rec {
   pname   = "SDL_mixer";
@@ -10,7 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "0alrhqgm40p4c92s26mimg9cm1y7rzr6m0p49687jxd9g6130i0n";
   };
 
-  buildInputs = [SDL libogg libvorbis];
+  buildInputs = [SDL libogg libvorbis]
+    ++ stdenv.lib.optional enableFluidSynth fluidsynth;
 
   configureFlags = "--disable-music-ogg-shared" + stdenv.lib.optionalString enableNativeMidi "--enable-music-native-midi-gpl";
 
