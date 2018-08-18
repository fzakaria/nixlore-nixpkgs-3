From: "Ruben Maher" <ruben@maher.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/alertmanager: add clusterAdvertiseAddress option
Date: Sat, 18 Aug 2018 12:18:50 +0000
Message-ID: <45302.patch.3fd09c42a190@nixpkgs.nixlore.dev>
In-Reply-To: <45302@nixpkgs.nixlore.dev>
References: <45302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45302/commits/3fd09c42a19064c58277f7e4071be1ddfcb127bc
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alertmanager fails to start when the memberlist library cannot find any private
IP addresses on the system.  This is a safeguard to avoid exposing cluster ports
over the internet unintentionally.  The workaround is to pass the
--cluster.advertise-address argument to AlertManager.

See also:
https://github.com/prometheus/alertmanager/pull/1437
https://github.com/prometheus/alertmanager/issues/1434
---
 .../services/monitoring/prometheus/alertmanager.nix  | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index 8a47c9f1e7d8..24c564d9adae 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -30,6 +30,17 @@ in {
         '';
       };
 
+      clusterAdvertiseAddress = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          If Alertmanager cannot find any private IP address on the host
+          machine, will fail to start unless an explicit advertise address is
+          provided.  In that case, you can use the machine's public IP address
+          here.
+        '';
+      };
+
       configuration = mkOption {
         type = types.attrs;
         default = {};
@@ -115,6 +126,7 @@ in {
         --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
         --log.level ${cfg.logLevel} \
         ${optionalString (cfg.webExternalUrl != null) ''--web.external-url ${cfg.webExternalUrl} \''}
+        ${optionalString (cfg.clusterAdvertiseAddress != null) ''--cluster.advertise-address ${cfg.clusterAdvertiseAddress} \''}
         ${optionalString (cfg.logFormat != null) "--log.format ${cfg.logFormat}"}
       '';
 
