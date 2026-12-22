From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/agnos: require allowTemporaryPorts
Date: Tue, 22 Dec 2026 13:52:27 +0000
Message-ID: <605987.patch.338871ce4049@nixpkgs.nixlore.dev>
In-Reply-To: <605987@nixpkgs.nixlore.dev>
References: <605987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605987/commits/338871ce404917e19384dd9511033018593dd0b6
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/agnos.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/security/agnos.nix b/nixos/modules/security/agnos.nix
index 7697fa5e523f..0973dff50670 100644
--- a/nixos/modules/security/agnos.nix
+++ b/nixos/modules/security/agnos.nix
@@ -247,6 +247,10 @@ in
           assertion = !cfg.temporarilyOpenFirewall || config.networking.firewall.enable;
           message = "temporarilyOpenFirewall is only useful when firewall is enabled";
         }
+        {
+          assertion = !cfg.temporarilyOpenFirewall || config.networking.firewall.allowTemporaryPorts;
+          message = "temporarilyOpenFirewall requires networking.firewall.allowTemporaryPorts";
+        }
       ];
 
       systemd.services.agnos = {
