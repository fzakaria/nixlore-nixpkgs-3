From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Implement suggested fixes for pull request
Date: Wed, 13 Mar 2019 16:33:08 +0000
Message-ID: <57589.patch.b2ad47046223@nixpkgs.nixlore.dev>
In-Reply-To: <57589@nixpkgs.nixlore.dev>
References: <57589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57589/commits/b2ad47046223f7d7ab3a0a38f5b8a1c7f7949a3d
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-punctuation
-move pkgconfig to nativeBuildInputs
-removed importing nixpkgs (mistake)
-use install command for installPhase
---
 pkgs/applications/audio/paulstretch/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/paulstretch/default.nix b/pkgs/applications/audio/paulstretch/default.nix
index a172238c8674..ce627eb79b63 100644
--- a/pkgs/applications/audio/paulstretch/default.nix
+++ b/pkgs/applications/audio/paulstretch/default.nix
@@ -12,7 +12,6 @@
 , portaudio
 , libsamplerate
 }:
-with (import <nixpkgs> {});
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
@@ -20,7 +19,7 @@ stdenv.mkDerivation rec {
   version = "2.2-2";
 
   meta = with stdenv.lib;
-    { description = "Produces high quality extreme sound stretching.";
+    { description = "Produces high quality extreme sound stretching";
       longDescription = ''
         This is a program for stretching the audio. It is suitable only for
         extreme sound stretching of the audio (like 50x) and for applying
@@ -39,6 +38,8 @@ stdenv.mkDerivation rec {
     sha256 = "06dy03dbz1yznhsn0xvsnkpc5drzwrgxbxdx0hfpsjn2xcg0jrnc";
   };
 
+  nativeBuildInputs = [ pkgconfig ];
+
   buildInputs = [
     audiofile
     libvorbis
@@ -46,7 +47,6 @@ stdenv.mkDerivation rec {
     fftw
     fftwFloat
     minixml
-    pkgconfig
     libmad
     libjack2
     portaudio
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir $out
-    cp paulstretch $out
+    install -Dm555 ./paulstretch $out/bin/paulstretch
   '';
 }
