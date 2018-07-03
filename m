From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Rename `readDirectory` to `packagesFromDirectory`
Date: Tue, 03 Jul 2018 16:35:40 +0000
Message-ID: <42923.patch.2c55c157bda5@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923/commits/2c55c157bda5c28d0a430bd37d01989e7e151e27
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as suggested by @roberth
---
 pkgs/development/haskell-modules/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index f5713b6cd202..289fa4b77363 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -385,8 +385,8 @@ rec {
   # Utility to convert a directory full of `cabal2nix`-generated files into a
   # package override set
   #
-  # readDirectory : Directory -> HaskellPackageOverrideSet
-  readDirectory =
+  # packagesFromDirectory : Directory -> HaskellPackageOverrideSet
+  packagesFromDirectory =
     { directory }:
 
     self: super:
