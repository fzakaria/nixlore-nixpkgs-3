From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/83] zeroad: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:28 +0000
Message-ID: <38858.patch.3736e357c909@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/3736e357c90945d6eddb17fd454e1765a1458bb2
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/0ad/game.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
index 4d5a4fe8379c..3146524d832e 100644
--- a/pkgs/games/0ad/game.nix
+++ b/pkgs/games/0ad/game.nix
@@ -3,10 +3,10 @@
 , libjpeg, zlib, curl, libogg, libvorbis, enet, miniupnpc
 , openal, libGLU_combined, xproto, libX11, libXcursor, nspr, SDL, SDL2
 , gloox, nvidia-texture-tools
-, withEditor ? true, wxGTK ? null
+, withEditor ? true, wxGTK_3 ? null
 }:
 
-assert withEditor -> wxGTK != null;
+assert withEditor -> wxGTK_3 != null;
 
 stdenv.mkDerivation rec {
   name = "0ad-${version}";
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     zlib curl libogg libvorbis enet miniupnpc openal
     libGLU_combined xproto libX11 libXcursor nspr SDL2 gloox
     nvidia-texture-tools
-  ] ++ lib.optional withEditor wxGTK;
+  ] ++ lib.optional withEditor wxGTK_3;
 
   NIX_CFLAGS_COMPILE = [
     "-I${xproto}/include/X11"
