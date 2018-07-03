From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fix type signature
Date: Tue, 03 Jul 2018 16:35:42 +0000
Message-ID: <42923.patch.05ca67107a42@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923/commits/05ca67107a42c3b5f545337823e3829f1dbb1deb
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index b730ef9b2ed7..c9dc7254800e 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -385,7 +385,7 @@ rec {
   # Utility to convert a directory full of `cabal2nix`-generated files into a
   # package override set
   #
-  # packagesFromDirectory : Directory -> HaskellPackageOverrideSet
+  # packagesFromDirectory : { directory : Directory, ... } -> HaskellPackageOverrideSet
   packagesFromDirectory =
     { directory, ... }:
 
