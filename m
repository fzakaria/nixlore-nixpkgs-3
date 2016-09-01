From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtcod: fix build
Date: Thu, 01 Sep 2016 08:33:27 +0000
Message-ID: <18178.patch.113116518992@nixpkgs.nixlore.dev>
In-Reply-To: <18178@nixpkgs.nixlore.dev>
References: <18178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18178/commits/113116518992dcc1a1716335536bd0bf88fbe762
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtcod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtcod/default.nix b/pkgs/development/libraries/libtcod/default.nix
index 959c544876f3..0374c7f89b7a 100644
--- a/pkgs/development/libraries/libtcod/default.nix
+++ b/pkgs/development/libraries/libtcod/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromBitbucket, cmake, SDL, mesa, upx }:
+{ stdenv, fetchFromBitbucket, cmake, SDL, mesa, upx, zlib }:
 
 stdenv.mkDerivation rec {
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags="-DLIBTCOD_SAMPLES=OFF";
 
-  buildInputs = [ cmake SDL mesa upx ];
+  buildInputs = [ cmake SDL mesa upx zlib ];
 
   meta = {
     description = "API for roguelike games";
