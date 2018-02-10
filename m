From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/55] vms module: add relevant entries to /etc/hosts
Date: Sat, 10 Feb 2018 22:15:19 +0000
Message-ID: <34823.patch.96083fe74a54@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/96083fe74a54a1d1ce40047cff33c36438caad4d
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index e4ff8e520096..b441487aa689 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -376,6 +376,16 @@ in
         };
       };
 
+    # TODO: put this behind an option
+    networking.extraHosts =
+      concatMapStrings (name:
+        ''
+          # machine MAC: ${cfg.machines.${name}.mac} vm-${name}.localhost
+          ${cfg.machines.${name}.ip4} vm-${name}.localhost
+          ${cfg.machines.${name}.ip6} vm-${name}.localhost
+        ''
+      ) (attrNames cfg.machines);
+
     networking.firewall.extraCommands =
     let ebtables = "${pkgs.ebtables}/bin/ebtables"; in
       ''
