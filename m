From: "f--t" <2817965+f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supercollider: fixed the dependencies
Date: Mon, 01 Jan 2018 03:49:10 +0000
Message-ID: <33262.patch.b1aeaaa9a549@nixpkgs.nixlore.dev>
In-Reply-To: <33262@nixpkgs.nixlore.dev>
References: <33262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33262/commits/b1aeaaa9a549cd733934f3de10a9a50e9a6917f3
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incorporated the reviewer's comments
---
 pkgs/development/interpreters/supercollider/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index e294888ead73..ca19ee8775b7 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -1,8 +1,7 @@
 { stdenv, fetchurl, cmake, pkgconfig
 , libjack2, libsndfile, fftw, curl, gcc
 , libXt, qtbase, qttools, qtwebkit, readline
-, withAlsa ? !stdenv.isDarwin, alsaLib             # ALSA is required for MIDI to work in SC
-, withAvahi ? false, avahi                         # Avahai is optional dependency
+, alsaLib , avahi
 , useSCEL ? false, emacs
 }:
 
@@ -26,12 +25,10 @@ stdenv.mkDerivation rec {
     -DSC_EL=${if useSCEL then "ON" else "OFF"}
   '';
 
-  nativeBuildInputs = [cmake pkgconfig qttools ]
-    ++ optional withAlsa alsaLib;
+  nativeBuildInputs = [ cmake pkgconfig qttools alsaLib ];
 
   buildInputs = [
-    gcc libjack2 libsndfile fftw curl libXt qtbase qtwebkit readline ]
-      ++ optional withAvahi avahi
+    gcc libjack2 libsndfile fftw curl libXt qtbase qtwebkit readline avahi ]
       ++ optional useSCEL emacs;
 
   meta = {
