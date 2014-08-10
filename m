From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/51] haskell-folds: mark as broken
Date: Sun, 10 Aug 2014 01:43:32 +0000
Message-ID: <3511.patch.bc70a073c681@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511/commits/bc70a073c6818f467ce154aaac800d89eea86cac
X-GitHub-Login: meisternu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/3526
---
 pkgs/development/libraries/haskell/folds/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/haskell/folds/default.nix b/pkgs/development/libraries/haskell/folds/default.nix
index 7e3fb5a2dc60..02f2feb47737 100644
--- a/pkgs/development/libraries/haskell/folds/default.nix
+++ b/pkgs/development/libraries/haskell/folds/default.nix
@@ -20,5 +20,7 @@ cabal.mkDerivation (self: {
     description = "Beautiful Folding";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
+    hydraPlatforms = self.stdenv.lib.platforms.none;
+    broken = true;
   };
 })
