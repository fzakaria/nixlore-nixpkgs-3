From: "Sean Lee" <freshdried@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Supercollider: add alsaLib as a dependency
Date: Wed, 01 Aug 2018 16:47:39 +0000
Message-ID: <44306.patch.23d2944ace75@nixpkgs.nixlore.dev>
In-Reply-To: <44306@nixpkgs.nixlore.dev>
References: <44306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44306/commits/23d2944ace7564a6f79f6ae49be1f653c0bcbcc0
X-GitHub-Login: sleexyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes broken MIDI functionality in the Supercollider IDE.

Supercollider's IDE's MIDI support only works if compiled with ALSA as it uses ALSA for MIDI on Linux.
---
 pkgs/development/interpreters/supercollider/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 2737fd6fae04..a5ab75cdc96b 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, pkgconfig
+{ stdenv, fetchurl, cmake, pkgconfig, alsaLib
 , libjack2, libsndfile, fftw, curl, gcc
 , libXt, qtbase, qttools, qtwebkit, readline
 , useSCEL ? false, emacs
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig qttools ];
 
   buildInputs = [
-    gcc libjack2 libsndfile fftw curl libXt qtbase qtwebkit readline ]
+    gcc libjack2 libsndfile alsaLib fftw curl libXt qtbase qtwebkit readline ]
       ++ optional useSCEL emacs;
 
   meta = {
