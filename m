From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] neutron: Fix a conflict on /etc/ethertype file between iptables and ebtables
Date: Thu, 13 Oct 2016 20:29:43 +0000
Message-ID: <19529.patch.111855e5e519@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/111855e5e5198a9d51282d44925484e6d0c4cfad
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/neutron.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 9f5c5b8799dc..55a98e21dc2f 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -118,7 +118,8 @@ let
   '';
   utils_env = pkgs.buildEnv {
     name = "utils";
-    paths = with pkgs; [package_set ebtables bridge-utils iproute procps conntrack_tools iputils dnsmasq coreutils iptables ipset ];
+    paths = with pkgs; [package_set ebtables bridge-utils iproute procps conntrack_tools iputils dnsmasq coreutils  ipset
+      (lib.overrideDerivation iptables (attrs: { configureFlags = iptables.configureFlags + '' --disable-nftables''; })) ];
   };
   package_set = pkgs.python.buildEnv.override {
     extraLibs = [ cfg.package ] ++ cfg.extraPackages;
