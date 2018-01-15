From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] some more cleanup
Date: Mon, 15 Jan 2018 15:53:20 +0000
Message-ID: <33903.patch.97f5412803f3@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/97f5412803f3679edbbe0916a814269b6e50b0c1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/default.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/development/lua-modules/default.nix b/pkgs/development/lua-modules/default.nix
index 77e0bff71783..0848133fbf30 100644
--- a/pkgs/development/lua-modules/default.nix
+++ b/pkgs/development/lua-modules/default.nix
@@ -1,7 +1,6 @@
 # inspired by pkgs/development/haskell-modules/default.nix
 { pkgs, stdenv, lib
 , lua
-
 , overrides ? (self: super: {})
 , initialPackages ? import ../../initial-packages.nix
 , nonLuarocksPackages ? import ./non-luarocks-packages.nix
@@ -11,28 +10,13 @@
 let
 
   inherit (lib) extends makeExtensible;
-  # inherit (haskellLib) makePackageSet;
-
-  # luarocks ?
-  # luaPackages = pkgs.callPackage makePackageSet {
-  #   package-set = initialPackages;
-  #   inherit stdenv haskellLib ghc buildHaskellPackages extensible-self all-cabal-hashes;
-  # };
-
-# # Applying this to an attribute set will cause nix-env to look
-  # # inside the set for derivations.
-  # recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
 
-  # recurseIntoAttrs
   initialPackages = (pkgs.callPackage ../../top-level/lua-packages.nix {
     inherit lua;
-    # inherit buildLuaPackage;
   });
 
   commonConfiguration = configurationCommon { inherit pkgs; };
-  # nixConfiguration = configurationNix { inherit pkgs haskellLib; };
 
-  # generatedPackages = pkgs.callPackage ./generated-packages.nix { };
   # when the generation of the file fails, just remove it
   generatedPackages = if (builtins.pathExists ./generated-packages.nix) then
     pkgs.callPackage ./generated-packages.nix { }
@@ -42,7 +26,6 @@ let
     (extends overrides
         (extends commonConfiguration
           (extends generatedPackages
-              # (extends nonLuarocksPackages
               initialPackages
               )
           )
@@ -50,4 +33,3 @@ let
           ;
 in
   extensible-self
-  # initialPackages
