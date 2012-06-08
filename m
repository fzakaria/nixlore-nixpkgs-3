From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Adding portaudio as a build input, the internal synth works with this option. Trying to copy the sound fonts from share to the correct place in the installPhase, currently not working.
Date: Fri, 08 Jun 2012 16:45:30 +0000
Message-ID: <9.patch.ce3281d0284c@nixpkgs.nixlore.dev>
In-Reply-To: <9@nixpkgs.nixlore.dev>
References: <9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9/commits/ce3281d0284c148525e4ac5aa7c346476ab7b3a7
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index a206c9ac4aca..2ece62477da4 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, alsaLib, cmake, freetype, jackaudio, libsndfile, pkgconfig, qt4 }:
+{ stdenv, fetchurl, alsaLib, cmake, freetype, jackaudio, libsndfile
+, pkgconfig, portaudio, qt4 }:
 
 stdenv.mkDerivation rec {
   version = "1.2";
@@ -9,7 +10,9 @@ stdenv.mkDerivation rec {
     sha256 = "05h2ika0qyqa5xd03nd45acsfpq8brkd5b4ca4n6n7cljyb0sjrc";
   };
 
-  buildInputs = [ alsaLib cmake freetype libsndfile pkgconfig qt4 jackaudio ];
+  buildInputs = 
+    [ alsaLib cmake freetype libsndfile pkgconfig portaudio qt4
+      jackaudio ];
 
   # Thanks Gentoo!
   # http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/media-sound/musescore/files/musescore-1.2-cflags.patch
@@ -26,6 +29,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin
     cp mscore/mscore $out/bin
+    mkdir -p $out/share/mscore-1.2
+    cp -r share/* $out/share/mscore-1.2/
   '';
 
   meta = with stdenv.lib; {
