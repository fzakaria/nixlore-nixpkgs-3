From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] zoom: fix gcc5 build
Date: Sat, 26 Mar 2016 15:20:47 +0000
Message-ID: <14220.patch.a4ed0524076c@nixpkgs.nixlore.dev>
In-Reply-To: <14220@nixpkgs.nixlore.dev>
References: <14220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14220/commits/a4ed0524076c620aa6fc8224ef08360ab72c2ee4
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/33122239/nixlog/1/raw
---
 pkgs/games/zoom/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/zoom/default.nix b/pkgs/games/zoom/default.nix
index 200b9c24c7db..d6e79289525d 100644
--- a/pkgs/games/zoom/default.nix
+++ b/pkgs/games/zoom/default.nix
@@ -2,21 +2,26 @@
 
 # !!! assert freetype == xorg.freetype
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "zoom-1.1.5";
   
   src = fetchurl {
-    url = http://www.logicalshift.co.uk/unix/zoom/zoom-1.1.5.tar.gz;
+    url = "http://www.logicalshift.co.uk/unix/zoom/${name}.tar.gz";
     sha256 = "1g6van7f7sg3zfcz80mncnnbccyg2hnm0hq4x558vpsm0lf7z5pj";
   };
   
   buildInputs = [ perl expat xlibsWrapper freetype ];
   
-  # Zoom doesn't add the right directory in the include path.
-  CFLAGS = [ "-I" (freetype + "/include/freetype2") ];
+  NIX_CFLAGS_COMPILE = [
+    # Zoom doesn't add the right directory in the include path.
+    "-I" (freetype + "/include/freetype2")
+
+    # for gcc5; c11 inline semantics breaks the build
+    "-fgnu89-inline"
+  ];
 
   meta = with stdenv.lib; {
-    description = "Player for Z-Code, TADS and HUGO stories or games, usually text adventures ('interactive fiction')";
+    description = "Player for Z-Code, TADS and HUGO stories or games";
     longDescription = ''
       Zoom is a player for Z-Code, TADS and HUGO stories or games. These are
       usually text adventures ('interactive fiction'), and were first created
