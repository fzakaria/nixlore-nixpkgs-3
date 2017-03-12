From: "Josef Vlach" <vlach.josef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Listing of haskell packages don't work on MacOS
Date: Sun, 12 Mar 2017 14:30:45 +0000
Message-ID: <23795.patch.c6235d601bf2@nixpkgs.nixlore.dev>
In-Reply-To: <23795@nixpkgs.nixlore.dev>
References: <23795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23795/commits/c6235d601bf28d20b124fa99a3938526c88646ad
X-GitHub-Login: VlachJosef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nix-env -f "<nixpkgs>" -qaP -A haskellPackages on MacOs result in:

error: attribute ‘llvm-general-darwin’ missing, at /nix/store/.../haskell-modules/configuration-nix.nix:231:10
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 85421ba960e8..7d12826cf36f 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -29,7 +29,7 @@
 
 with import ./lib.nix { inherit pkgs; };
 
-self: super: builtins.intersectAttrs super {
+self: super: {
 
   # Apply NixOS-specific patches.
   ghc-paths = appendPatch super.ghc-paths ./patches/ghc-paths-nix.patch;
