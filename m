From: "Simon Lackerbauer" <simon@lackerbauer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lbreakout2: init at 2.6.5
Date: Fri, 09 Jun 2017 08:00:16 +0000
Message-ID: <26483.patch.762aa2b819a8@nixpkgs.nixlore.dev>
In-Reply-To: <26483@nixpkgs.nixlore.dev>
References: <26483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26483/commits/762aa2b819a856b2c99f7319a75726a8aef11d98
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lbreakout2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/lbreakout2/default.nix b/pkgs/games/lbreakout2/default.nix
index 68af5bf5857c..e2994d89e355 100644
--- a/pkgs/games/lbreakout2/default.nix
+++ b/pkgs/games/lbreakout2/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchurl, SDL, SDL_mixer, zlib, libpng, gcc }:
+{ stdenv, fetchurl, SDL, SDL_mixer, zlib, libpng }:
 
 stdenv.mkDerivation rec {
   name = "lbreakout2-${version}";
   version = "2.6.5";
-  buildInputs = [ SDL SDL_mixer zlib libpng gcc ];
+  buildInputs = [ SDL SDL_mixer zlib libpng ];
 
   src = fetchurl {
-    url = "http://downloads.sourceforge.net/lgames/${name}.tar.gz";
+    url = "mirror://sourceforge/lgames/${name}.tar.gz";
     sha256 = "0vwdlyvh7c4y80q5vp7fyfpzbqk9lq3w8pvavi139njkalbxc14i";
   };
 
