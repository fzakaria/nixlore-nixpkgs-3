From: "Jonas Hoersch" <coroa@online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mathematica: remove meta.platforms
Date: Sun, 15 Sep 2013 12:29:12 +0000
Message-ID: <968.patch.aa601450db27@nixpkgs.nixlore.dev>
In-Reply-To: <968@nixpkgs.nixlore.dev>
References: <968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/968/commits/aa601450db270eff995e5fac44023c6616c3fb47
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra refusing to build unfree packages, anyway, this instruction will
have no effect.
---
 pkgs/applications/science/math/mathematica/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index cb625694635d..d0429a45190e 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -122,8 +122,5 @@ stdenv.mkDerivation rec {
     description = "Wolfram Mathematica computational software system";
     homepage = "http://www.wolfram.com/mathematica/";
     license = "unfree";
-
-    platforms = stdenv.lib.platforms.linux;
   };
-
 }
