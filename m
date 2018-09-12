From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alertmanager service: add mesh nickname & password options
Date: Wed, 12 Sep 2018 12:37:42 +0000
Message-ID: <46571.patch.8c2a63dab0eb@nixpkgs.nixlore.dev>
In-Reply-To: <46571@nixpkgs.nixlore.dev>
References: <46571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46571/commits/8c2a63dab0eb2df53439d87d83b73aca470fb5e9
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/alertmanager.nix     | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index 3e8be2820e6e..e512af084403 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -115,6 +115,22 @@ in {
           Initial peers for HA mesh cluster.
         '';
       };
+
+      meshNickName = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Nick name of this alertmanager instance. Defaults to the hostname.
+        '';
+      };
+
+      meshPassword = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Password for the alertmanager mesh. Disables encryption if null.
+        '';
+      };
     };
   };
 
@@ -140,6 +156,8 @@ in {
           --storage.path ${cfg.stateDir} \
           ${optionalString (cfg.webExternalUrl != null) ''--web.external-url ${cfg.webExternalUrl}''} \
           ${optionalString (cfg.logFormat != null) "--log.format ${cfg.logFormat}"} \
+          ${optionalString (cfg.meshNickName != null) "--mesh.nickname ${cfg.meshNickName}"} \
+          ${optionalString (cfg.meshPassword != null) "--mesh.password ${cfg.meshPassword}"} \
           ${toString (map (peer: "--mesh.peer ${peer}:6783") cfg.meshPeers)}
       '';
 
