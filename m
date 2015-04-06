From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Higan: minor update
Date: Mon, 06 Apr 2015 02:24:25 +0000
Message-ID: <7200.patch.ff41904ab19b@nixpkgs.nixlore.dev>
In-Reply-To: <7200@nixpkgs.nixlore.dev>
References: <7200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7200/commits/ff41904ab19bafee0267fd460d2d6e81abe1c0e5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating source url
---
 pkgs/misc/emulators/higan/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/higan/default.nix b/pkgs/misc/emulators/higan/default.nix
index b3c793f00e1c..1ef6b7fb0a3f 100644
--- a/pkgs/misc/emulators/higan/default.nix
+++ b/pkgs/misc/emulators/higan/default.nix
@@ -11,6 +11,7 @@
 assert guiToolkit == "gtk" || guiToolkit == "qt4";
 assert (guiToolkit == "gtk" -> gtk != null) || (guiToolkit == "qt4" -> qt4 != null);
 
+with stdenv.lib;
 stdenv.mkDerivation rec {
 
   name = "higan-${version}";
@@ -18,12 +19,12 @@ stdenv.mkDerivation rec {
   sourceName = "higan_v${version}-source";
 
   src = fetchurl {
-    urls = [ "http://byuu.org/files/${sourceName}.tar.xz" "http://byuu.net/files/${sourceName}.tar.xz" ];
+    urls = [ "http://files.byuu.org/download/${sourceName}.tar.xz" ];
     sha256 = "06qm271pzf3qf2labfw2lx6k0xcd89jndmn0jzmnc40cspwrs52y";
     curlOpts = "--user-agent 'Mozilla/5.0'"; # the good old user-agent trick...
   };
 
-  buildInputs = with stdenv.lib;
+  buildInputs = 
   [ pkgconfig libX11 libXv udev mesa SDL libao openal pulseaudio ]
   ++ optionals (guiToolkit == "gtk") [ gtk ]
   ++ optionals (guiToolkit == "qt4") [ qt4 ];
@@ -65,7 +66,7 @@ stdenv.mkDerivation rec {
     chmod +x $out/bin/higan-init.sh
   '';
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "An open-source, cycle-accurate Nintendo multi-system emulator";
     longDescription = ''
       Higan (formerly bsnes) is a Nintendo multi-system emulator.
