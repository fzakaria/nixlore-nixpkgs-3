From: "Simon Lackerbauer" <simon@lackerbauer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alertmanager: add meshing capabilities
Date: Wed, 12 Sep 2018 12:37:40 +0000
Message-ID: <46571.patch.5b3135a3e6fc@nixpkgs.nixlore.dev>
In-Reply-To: <46571@nixpkgs.nixlore.dev>
References: <46571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46571/commits/5b3135a3e6fcf6d416de75c192f8765c585ead4a
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/alertmanager.nix    | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index 8a47c9f1e7d8..e007a647c96a 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -99,6 +99,14 @@ in {
           Open port in firewall for incoming connections.
         '';
       };
+
+      meshPeers = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          Initial peers for HA mesh cluster.
+        '';
+      };
     };
   };
 
@@ -111,11 +119,12 @@ in {
       after    = [ "network.target" ];
       script = ''
         ${pkgs.prometheus-alertmanager.bin}/bin/alertmanager \
-        --config.file ${alertmanagerYml} \
-        --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-        --log.level ${cfg.logLevel} \
-        ${optionalString (cfg.webExternalUrl != null) ''--web.external-url ${cfg.webExternalUrl} \''}
-        ${optionalString (cfg.logFormat != null) "--log.format ${cfg.logFormat}"}
+          --config.file ${alertmanagerYml} \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          --log.level ${cfg.logLevel} \
+          ${optionalString (cfg.webExternalUrl != null) ''--web.external-url ${cfg.webExternalUrl}''} \
+          ${optionalString (cfg.logFormat != null) "--log.format ${cfg.logFormat}"} \
+          ${toString (map (peer: "--mesh.peer ${peer}:6783") cfg.meshPeers)}
       '';
 
       serviceConfig = {
