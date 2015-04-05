From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl: update from 2015.03.24 to 2015.04.03
Date: Sun, 05 Apr 2015 12:40:02 +0000
Message-ID: <7179.patch.835a0e154022@nixpkgs.nixlore.dev>
In-Reply-To: <7179@nixpkgs.nixlore.dev>
References: <7179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7179/commits/835a0e154022dfc6d64930ea6c300a6b3338685e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/youtube-dl/default.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index d6d8fa084be1..60d31fec8c3d 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -1,18 +1,16 @@
 { stdenv, fetchurl, makeWrapper, python, zip, pandoc, ffmpeg }:
 
-let
-  version = "2015.03.24";
-in
+with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "youtube-dl-${version}";
+  version = "2015.04.03";
 
   src = fetchurl {
     url = "http://youtube-dl.org/downloads/${version}/${name}.tar.gz";
-    sha256 = "1m462hcgizdp59s9h62hjwhq4vjrgmck23x2bh5jvb9vjpcfqjxv";
+    sha256 = "0ndzswv6vq5ld5p1ny23sh76cx6acf8yli9gi9r21dm94ida2885";
   };
 
-  buildInputs = [ python makeWrapper ];
-  nativeBuildInputs = [ zip pandoc ];
+  buildInputs = [ python makeWrapper zip pandoc ];
 
   patchPhase = ''
     rm youtube-dl
@@ -31,9 +29,14 @@ stdenv.mkDerivation rec {
     homepage = "http://rg3.github.com/youtube-dl/";
     repositories.git = https://github.com/rg3/youtube-dl.git;
     description = "Command-line tool to download videos from YouTube.com and other sites";
-    license = stdenv.lib.licenses.unlicense;
-
-    platforms = with stdenv.lib.platforms; linux ++ darwin;
-    maintainers = with stdenv.lib.maintainers; [ bluescreen303 simons phreedom AndersonTorres fuuzetsu ];
+    longDescription = ''
+      youtube-dl is a small, Python-based command-line program
+      to download videos from YouTube.com and a few more sites.
+      youtube-dl is released to the public domain, which means
+      you can modify it, redistribute it or use it however you like.
+    '';
+    license = licenses.publicDomain;
+    platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [ bluescreen303 simons phreedom AndersonTorres fuuzetsu ];
   };
 }
