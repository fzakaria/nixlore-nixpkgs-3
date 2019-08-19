From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/firewall: rename iptables-compat to iptables-nftables-compat
Date: Mon, 19 Aug 2019 17:31:59 +0000
Message-ID: <66953.patch.ffa80e75b7a9@nixpkgs.nixlore.dev>
In-Reply-To: <66953@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953/commits/ffa80e75b7a95d78173e2c787011eb85d7f9e2c8
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index a1755fd84d4a..5919962837a2 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -334,7 +334,8 @@ in
       package = mkOption {
         type = types.package;
         default = pkgs.iptables;
-        example = pkgs.iptables-compat;
+        defaultText = "pkgs.iptables";
+        example = literalExample "pkgs.iptables-nftables-compat";
         description =
           ''
             The iptables package to use for running the firewall service."
