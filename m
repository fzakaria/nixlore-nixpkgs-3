From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] buildinputs
Date: Thu, 18 Oct 2018 20:43:33 +0000
Message-ID: <48684.patch.bac15d8bc4b8@nixpkgs.nixlore.dev>
In-Reply-To: <48684@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684/commits/bac15d8bc4b8182de1aa78585a9dc03501be6ea1
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/jack-tools/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
index 4140d8a1459d..5237a25f36dc 100644
--- a/pkgs/tools/audio/jack-tools/default.nix
+++ b/pkgs/tools/audio/jack-tools/default.nix
@@ -29,8 +29,13 @@ in stdenv.mkDerivation rec {
     chmod -R +rw $sourceRoot/cmd/c-common
   '';
  
- nativeBuildInputs = [
+  nativeBuildInputs = [
     pkgconfig
+    asciidoc
+    libtool
+  ];
+
+  buildInputs = [
     libjack2
     alsaLib
     libGL
@@ -40,16 +45,13 @@ in stdenv.mkDerivation rec {
     libsamplerate
     liblo
     ncurses
-    libtool
     xorg.libXext
     xorg.libXt
-    asciidoc
     libxslt
     libxml2 
     libpng
   ];
 
-
   buildPhase = ''
     cd cmd/c-common
     make
@@ -79,7 +81,6 @@ in stdenv.mkDerivation rec {
     cp jack-scope $out/bin
     cp jack-transport $out/bin
     cp jack-udp $out/bin
-
   '';
 
   meta = {
@@ -88,6 +89,5 @@ in stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl3;
     maintainers = with stdenv.lib.maintainers; [ hark ];
     platforms = stdenv.lib.platforms.linux;
-
   };
 }
