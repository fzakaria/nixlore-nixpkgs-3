From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.poker-eval: obsolete
Date: Sun, 18 Nov 2018 18:26:45 +0000
Message-ID: <50614.patch.db8991b2cb48@nixpkgs.nixlore.dev>
In-Reply-To: <50614@nixpkgs.nixlore.dev>
References: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614/commits/db8991b2cb487cc780628fe1c4689ffd6367cb66
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpoker-eval is removed from nixpkgs
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3a8687eecbe4..e4edb59171f5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -166283,7 +166283,7 @@ self: {
        librarySystemDepends = [ poker-eval ];
        description = "Binding to libpoker-eval";
        license = stdenv.lib.licenses.publicDomain;
-     }) {inherit (pkgs) poker-eval;};
+     }) {poker-eval = null;};
 
   "pokitdok" = callPackage
     ({ mkDerivation, aeson, base, base64-string, bytestring
