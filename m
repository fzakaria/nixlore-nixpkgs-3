From: "hsloan" <ishaqsloan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/68] newt: Don't use stdenv.cross
Date: Mon, 26 Jun 2017 23:21:07 +0000
Message-ID: <26884.patch.8b726dc11654@nixpkgs.nixlore.dev>
In-Reply-To: <26884@nixpkgs.nixlore.dev>
References: <26884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26884/commits/8b726dc11654901224b3142348b8a55460fae550
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/newt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
index 8a4b793cad79..9002d06693e5 100644
--- a/pkgs/development/libraries/newt/default.nix
+++ b/pkgs/development/libraries/newt/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   NIX_LDFLAGS = "-lncurses";
 
   crossAttrs = {
-    makeFlags = "CROSS_COMPILE=${stdenv.cross.config}-";
+    makeFlags = "CROSS_COMPILE=${stdenv.cc.prefix}";
   };
 
   meta = with stdenv.lib; {
