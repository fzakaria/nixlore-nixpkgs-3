From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] haskell-criterion: temporarily disable test-suite
Date: Mon, 11 Aug 2014 01:31:34 +0000
Message-ID: <3533.patch.618a28e17f7b@nixpkgs.nixlore.dev>
In-Reply-To: <3533@nixpkgs.nixlore.dev>
References: <3533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3533/commits/618a28e17f7b7aa888b93319146a2827dc1cbe9a
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bos/criterion/issues/57
---
 pkgs/development/libraries/haskell/criterion/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/criterion/default.nix b/pkgs/development/libraries/haskell/criterion/default.nix
index 2dd4c6ac7f49..7cac43769f81 100644
--- a/pkgs/development/libraries/haskell/criterion/default.nix
+++ b/pkgs/development/libraries/haskell/criterion/default.nix
@@ -22,6 +22,7 @@ cabal.mkDerivation (self: {
     HUnit QuickCheck statistics testFramework testFrameworkHunit
     testFrameworkQuickcheck2 vector
   ];
+  doCheck = false;
   meta = {
     homepage = "http://www.serpentine.com/criterion";
     description = "Robust, reliable performance measurement and analysis";
