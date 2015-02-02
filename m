From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellng-mysql: fix build
Date: Mon, 02 Feb 2015 22:48:37 +0000
Message-ID: <6111.patch.0ea5bb810cb5@nixpkgs.nixlore.dev>
In-Reply-To: <6111@nixpkgs.nixlore.dev>
References: <6111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6111/commits/0ea5bb810cb53b658db4e489dea82d4bab788f60
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c59e2fe79e87..1c00deb28cd6 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -82872,7 +82872,7 @@ self: {
        description = "A low-level MySQL client library";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-     }) { mysqlConfig = null;  inherit (pkgs) zlib;};
+     }) { mysqlConfig = pkgs.mysql; inherit (pkgs) zlib; };
 
   "mysql-effect" = callPackage
     ({ mkDerivation, base, bytestring, extensible-effects, mysql
