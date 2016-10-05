From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] darkice: fix and simplify dependencies
Date: Wed, 05 Oct 2016 15:06:08 +0000
Message-ID: <19263.patch.2063d5ba4c8a@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/2063d5ba4c8a17b40da70f6b7f8ec8dda0e872ec
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/darkice/default.nix | 34 +++++++---------------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/tools/audio/darkice/default.nix b/pkgs/tools/audio/darkice/default.nix
index d9e1d196915f..7beca27ff9e8 100644
--- a/pkgs/tools/audio/darkice/default.nix
+++ b/pkgs/tools/audio/darkice/default.nix
@@ -1,24 +1,9 @@
-{ stdenv, buildEnv, fetchurl
+{ stdenv, buildEnv, fetchurl, pkgconfig
 , libjack2, alsaLib, libpulseaudio
 , faac, lame, libogg, libopus, libvorbis, libsamplerate
 }:
 
-let
-  oggEnv = buildEnv {
-    name = "env-darkice-ogg";
-    paths = [
-      libopus.dev libopus libvorbis.dev libvorbis libogg.dev libogg
-    ];
-  };
-
-  darkiceEnv = buildEnv {
-    name = "env-darkice";
-    paths = [
-      lame.out lame.lib libpulseaudio libpulseaudio.dev alsaLib alsaLib.dev libsamplerate.out libsamplerate.dev
-    ];
-  };
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "darkice-${version}";
   version = "1.3";
 
@@ -27,17 +12,14 @@ in stdenv.mkDerivation rec {
     sha256 = "1rlxds7ssq7nk2in4s46xws7xy9ylxsqgcz85hxjgh17lsm0y39c";
   };
 
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    libopus libvorbis libogg libpulseaudio alsaLib libsamplerate libjack2 lame
+  ];
+
   configureFlags = [
-    "--with-alsa-prefix=${darkiceEnv}"
     "--with-faac-prefix=${faac}"
-    "--with-jack-prefix=${libjack2}"
-    "--with-lame-prefix=${darkiceEnv}"
-    "--with-opus-prefix=${oggEnv}"
-    "--with-pulseaudio-prefix=${darkiceEnv}"
-    "--with-samplerate-prefix=${darkiceEnv}"
-    "--with-vorbis-prefix=${oggEnv}"
-#    "--with-aacplus-prefix=${aacplus}" ### missing: aacplus
-#    "--with-twolame-prefix=${twolame}" ### missing: twolame
+    "--with-lame-prefix=${lame.lib}"
   ];
 
   patches = [ ./fix-undeclared-memmove.patch ];
