From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] neutron: add extraML2Config option
Date: Thu, 05 Nov 2015 18:46:56 +0000
Message-ID: <10839.patch.0e3f4fa79949@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/0e3f4fa7994959dc91bfd9c5bc7328401d08cb30
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/neutron.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index a5d98732a7d1..1d671fd54590 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -57,6 +57,7 @@ let
     enable_security_group = True
     firewall_driver = neutron.agent.linux.iptables_firewall.IptablesFirewallDriver
 
+    ${cfg.extraML2Config}
   '';
   neutronConf = pkgs.writeText "neutron.conf" ''
     [DEFAULT]
@@ -142,6 +143,13 @@ in {
       '';
     };
 
+    extraML2Config = mkOption {
+      type = types.str;
+      default = "";
+      description = ''
+      '';
+    };
+
     # TODO: s/Nova/Neutron/
     enableSingleNode = mkOption {
       default = false;
