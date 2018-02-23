From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] lmms: allow to disable pulseaudio and jack
Date: Fri, 23 Feb 2018 04:04:22 +0000
Message-ID: <35374.patch.194af0410c58@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374/commits/194af0410c58bbe349afa17407134f2fb528107f
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lmms/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
index 25d7f2ed015b..079534045a58 100644
--- a/pkgs/applications/audio/lmms/default.nix
+++ b/pkgs/applications/audio/lmms/default.nix
@@ -1,7 +1,15 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, alsaLib ? null, fftwFloat, fltk13
-, fluidsynth ? null, lame ? null, libgig ? null, libjack2 ? null, libpulseaudio ? null
+{ config, lib, stdenv, fetchFromGitHub, cmake, pkgconfig, alsaLib ? null, fftwFloat, fltk13
+, fluidsynth ? null, lame ? null, libgig ? null
 , libsamplerate, libsoundio ? null, libsndfile, libvorbis ? null, portaudio ? null
-, qtbase, qttools, SDL ? null }:
+, qtbase, qttools, SDL ? null
+, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
+, jackSupport ? stdenv.isLinux, libjack2 ? null
+}:
+
+with lib;
+
+assert pulseaudioSupport -> libpulseaudio != null;
+assert jackSupport -> libjack2 != null;
 
 stdenv.mkDerivation rec {
   name = "lmms-${version}";
@@ -23,8 +31,6 @@ stdenv.mkDerivation rec {
     fluidsynth
     lame
     libgig
-    libjack2
-    libpulseaudio
     libsamplerate
     libsndfile
     libsoundio
@@ -32,7 +38,9 @@ stdenv.mkDerivation rec {
     portaudio
     qtbase
     SDL # TODO: switch to SDL2 in the next version
-  ];
+  ]
+  ++ optional pulseaudioSupport libpulseaudio
+  ++ optional jackSupport libjack2;
 
   cmakeFlags = [ "-DWANT_QT5=ON" ];
   enableParallelBuilding = true;
