From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] networking.nat: replace network-interfaces.target
Date: Mon, 03 Oct 2016 16:53:50 +0000
Message-ID: <19199.patch.8524df12590f@nixpkgs.nixlore.dev>
In-Reply-To: <19199@nixpkgs.nixlore.dev>
References: <19199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19199/commits/8524df12590f09966e783edfe4cc8aed1cbe33c3
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can replace this safely with network-pre because iptables does not
care whether the interfaces exist or not.
---
 nixos/modules/services/networking/nat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 9d163e60d5ea..23f1b2476ebe 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -171,7 +171,7 @@ in
     systemd.services = mkIf (!config.networking.firewall.enable) { nat = {
       description = "Network Address Translation";
       wantedBy = [ "network.target" ];
-      after = [ "network-interfaces.target" "systemd-modules-load.service" ];
+      after = [ "network-pre.target" "systemd-modules-load.service" ];
       path = [ pkgs.iptables ];
       unitConfig.ConditionCapability = "CAP_NET_ADMIN";
 
