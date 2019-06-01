From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "wireguard: restart on failure"
Date: Sat, 01 Jun 2019 14:42:23 +0000
Message-ID: <62400.patch.fb1e7436dd16@nixpkgs.nixlore.dev>
In-Reply-To: <62400@nixpkgs.nixlore.dev>
References: <62400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62400/commits/fb1e7436dd160e1f8b6252756cea8eb077e2724c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ced7cfc02523e1bbc636373d24b7d16110ee587e.

See: https://github.com/NixOS/nixpkgs/pull/62325
---
 nixos/modules/services/networking/wireguard.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 7a3b446b6f46..41aff1480a05 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -197,9 +197,7 @@ let
         path = with pkgs; [ kmod iproute wireguard-tools ];
 
         serviceConfig = {
-          Type = "simple";
-          Restart = "on-failure";
-          RestartSec = "5s";
+          Type = "oneshot";
           RemainAfterExit = true;
         };
 
