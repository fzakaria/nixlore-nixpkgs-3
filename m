From: "Matthias Wimmer" <m@tthias.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosegarden: add alsaLib as a dependency
Date: Sun, 19 Jan 2020 13:49:16 +0000
Message-ID: <78026.patch.ebb3fa0f7c73@nixpkgs.nixlore.dev>
In-Reply-To: <78026@nixpkgs.nixlore.dev>
References: <78026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78026/commits/ebb3fa0f7c7365038a7393e6a5c90ea8e2614e13
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without ALSA rosegarden will be built without MIDI support.

Fixes #77988
---
 pkgs/applications/audio/rosegarden/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/rosegarden/default.nix b/pkgs/applications/audio/rosegarden/default.nix
index 7c4cefb6ba4b..aaceab6dc084 100644
--- a/pkgs/applications/audio/rosegarden/default.nix
+++ b/pkgs/applications/audio/rosegarden/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, cmake, makedepend, perl, pkgconfig, qttools, wrapQtAppsHook
-, dssi, fftwSinglePrec, ladspaH, ladspaPlugins, libjack2
+, dssi, fftwSinglePrec, ladspaH, ladspaPlugins, libjack2, alsaLib
 , liblo, liblrdf, libsamplerate, libsndfile, lirc ? null, qtbase }:
 
 stdenv.mkDerivation (rec {
@@ -30,6 +30,7 @@ stdenv.mkDerivation (rec {
     libsndfile
     lirc
     qtbase
+    alsaLib
   ];
 
   enableParallelBuilding = true;
