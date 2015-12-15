From: "Tom Dimiduk" <tom@dimiduk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tome4: 1.3.1 -> 1.3.3
Date: Tue, 15 Dec 2015 01:07:39 +0000
Message-ID: <11724.patch.46b57614d9fa@nixpkgs.nixlore.dev>
In-Reply-To: <11724@nixpkgs.nixlore.dev>
References: <11724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11724/commits/46b57614d9fab25550aefa235dcc011e23816f77
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tome4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/tome4/default.nix b/pkgs/games/tome4/default.nix
index 7b7b0808aa99..8ad0f7723c0f 100644
--- a/pkgs/games/tome4/default.nix
+++ b/pkgs/games/tome4/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, openal, libvorbis, mesa_glu, premake4, SDL2, SDL2_image, SDL2_ttf}:
 
 stdenv.mkDerivation rec {
-  version = "1.3.1";
+  version = "1.3.3";
   name = "tome4-${version}";
   src = fetchurl {
-    url = "http://te4.org/dl/t-engine/t-engine4-src-1.3.1.tar.bz2";
-    sha256 = "9b6658e29ad3be9f8469a61e724350f4dfec676777e471f633d616443dfbc7e7";
+    url = "http://te4.org/dl/t-engine/t-engine4-src-${version}.tar.bz2";
+    sha256 = "d4c6d6aa0cb73b28172cebf89e4271b0a51c6e7dea744ce9c6d6042dd076e9cd";
   };
   buildInputs = [ mesa_glu openal libvorbis SDL2 SDL2_ttf SDL2_image premake4 ];
   preConfigure = ''
