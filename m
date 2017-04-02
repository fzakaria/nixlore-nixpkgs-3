From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update monero.nix
Date: Sun, 02 Apr 2017 21:23:19 +0000
Message-ID: <24576.patch.555ac62db610@nixpkgs.nixlore.dev>
In-Reply-To: <24576@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576/commits/555ac62db610c20870c6a726d285c13ba009583b
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/monero.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/blockchain/monero.nix b/nixos/modules/services/blockchain/monero.nix
index 57a758f9a287..d04f13dbd3c8 100644
--- a/nixos/modules/services/blockchain/monero.nix
+++ b/nixos/modules/services/blockchain/monero.nix
@@ -72,18 +72,19 @@ in
 
       package = mkOption {
         default = pkgs.monero;
+        description = "Package to use";
         type = types.package;
       };
 
       user = mkOption {
          default = "monero";
-         defaultText = "Monero daemon user"; 
+         description = "Monero daemon user"; 
          type = types.str;
       };
 
       group = mkOption {
          default = "monero";
-         defaultText = "Monero daemon group";
+         description = "Monero daemon group";
          type = types.str;
       };
 
@@ -99,6 +100,7 @@ in
 
       wallets = mkOption {
         default = {};
+        description = "Additional wallet RPC daemons to start";
         type = with types; attrsOf (submodule {
 
           options = {
