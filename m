From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smplayer: wrap mplayer
Date: Wed, 31 Aug 2016 22:07:12 +0000
Message-ID: <18171.patch.6eff38e7b028@nixpkgs.nixlore.dev>
In-Reply-To: <18171@nixpkgs.nixlore.dev>
References: <18171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18171/commits/6eff38e7b02820eecacc7517ed8fec7c44416f73
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smplayer calls mplayer internally, so it fails then mplayer is not
present at runtime.
---
 pkgs/applications/video/smplayer/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/smplayer/default.nix b/pkgs/applications/video/smplayer/default.nix
index 15b178fc8e6e..d8640a271d57 100644
--- a/pkgs/applications/video/smplayer/default.nix
+++ b/pkgs/applications/video/smplayer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, qmakeHook, qtscript }:
+{ stdenv, fetchurl, qmakeHook, qtscript, mplayer, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "smplayer-16.1.0";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./basegui.cpp.patch ];
 
-  buildInputs = [ qmakeHook qtscript ];
+  buildInputs = [ qmakeHook qtscript makeWrapper ];
 
   dontUseQmakeConfigure = true;
 
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
     makeFlags="PREFIX=$out"
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/smplayer --suffix PATH : ${mplayer}/bin
+  '';
+
   meta = {
     description = "A complete front-end for MPlayer";
     homepage = "http://smplayer.sourceforge.net/";
