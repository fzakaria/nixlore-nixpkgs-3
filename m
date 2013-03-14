From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmus: update to 2.5.0
Date: Thu, 14 Mar 2013 13:59:44 +0000
Message-ID: <380.patch.33379ae58af4@nixpkgs.nixlore.dev>
In-Reply-To: <380@nixpkgs.nixlore.dev>
References: <380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380/commits/33379ae58af46771de25acfb22fb3bd9c146802c
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version builds with current ffmpeg.
CUE support is nice too.
---
 pkgs/applications/audio/cmus/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index 1bfb2df2745c..2ea37e2bd237 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -2,17 +2,17 @@
 
 stdenv.mkDerivation rec {
   name = "cmus-${version}";
-  version = "2.3.3";
-
-  configurePhase = "./configure prefix=$out";
-
-  buildInputs = [ ncurses pkgconfig alsaLib flac libmad ffmpeg libvorbis mpc mp4v2 ];
+  version = "2.5.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/cmus/cmus-v${version}.tar.bz2";
-    sha256 = "13hc5d7h2ayjwnip345hc59rpjj9fgrp1i5spjw3s14prdqr733v";
+    sha256 = "1pwd3jifv12yr0yr77hsv5c9y8ay6kn2b5a3s5i8v2c882vgl890";
   };
 
+  configurePhase = "./configure prefix=$out";
+
+  buildInputs = [ ncurses pkgconfig alsaLib flac libmad ffmpeg libvorbis mpc mp4v2 ];
+
   meta = {
     description = "cmus is a small, fast and powerful console music player for Linux and *BSD";
     homepage = http://cmus.sourceforge.net;
