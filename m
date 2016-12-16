From: "Paul Liu" <paul@thev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update meta.platform to linux ++ darwin for netpbm
Date: Fri, 16 Dec 2016 00:09:45 +0000
Message-ID: <21194.patch.4c4926e27549@nixpkgs.nixlore.dev>
In-Reply-To: <21194@nixpkgs.nixlore.dev>
References: <21194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21194/commits/4c4926e275491534ce1566cf7175fd21c2c94436
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/netpbm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
index 9c5bde86e44d..d0381e912511 100644
--- a/pkgs/tools/graphics/netpbm/default.nix
+++ b/pkgs/tools/graphics/netpbm/default.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
     homepage = http://netpbm.sourceforge.net/;
     description = "Toolkit for manipulation of graphic images";
     license = "GPL,free";
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
