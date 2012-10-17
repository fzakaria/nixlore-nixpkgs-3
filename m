From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] - makeWrapper doesn't cd, so we'll make our own Wrapper.
Date: Wed, 17 Oct 2012 03:22:50 +0000
Message-ID: <159.patch.9c18969cd7f8@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159/commits/9c18969cd7f8c6a17a503fdc074b120159a9b4b6
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/worldofgoo/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/worldofgoo/default.nix b/pkgs/games/worldofgoo/default.nix
index 2a5c3b8532b8..0226edc34236 100644
--- a/pkgs/games/worldofgoo/default.nix
+++ b/pkgs/games/worldofgoo/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, config, requireFile, makeWrapper
+{ stdenv, config, requireFile
 , libX11, libXext, libXau, libxcb, libXdmcp , SDL, SDL_mixer, libvorbis, mesa
 , demo ? true }:
 
@@ -40,7 +40,6 @@ stdenv.mkDerivation rec {
       '';
 
   phases = "unpackPhase installPhase";
-  buildInputs = [ makeWrapper ];
 
   # XXX: stdenv.lib.makeLibraryPath doesn't pick up /lib64
   libPath = stdenv.lib.makeLibraryPath [ stdenv.gcc.gcc stdenv.gcc.libc ] 
@@ -55,7 +54,14 @@ stdenv.mkDerivation rec {
 
     cp -r * $out/libexec/2dboy/WorldOfGoo/
 
-    makeWrapper $out/libexec/2dboy/WorldOfGoo/WorldOfGoo.bin64 $out/bin/WorldOfGoo
+    #makeWrapper doesn't do cd. :(
+
+    cat > $out/bin/WorldofGoo << EOF
+    #!/bin/sh
+    cd $out/libexec/2dboy/WorldOfGoo
+    exec ./WorldOfGoo.bin64
+    EOF
+    chmod +x $out/bin/WorldofGoo
   '';
 
   meta = {
