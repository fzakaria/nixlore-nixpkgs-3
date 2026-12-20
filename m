From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus/exporters/podman: add collector.diskUsage option
Date: Sun, 20 Dec 2026 16:42:44 +0000
Message-ID: <605118.patch.cf364e3b7a0a@nixpkgs.nixlore.dev>
In-Reply-To: <605118@nixpkgs.nixlore.dev>
References: <605118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605118/commits/cf364e3b7a0a59540d933175101c05db7943e19a
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the exporter's --collector.disk-usage flag, this flag was
introduced in 2.1.0
---
 .../services/monitoring/prometheus/exporters/podman.nix     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
index c661075d98ee..b872ec2c1527 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
@@ -41,6 +41,7 @@ let
   ++ boolFlag "--collector.store-labels" cfg.collector.storeLabels
   ++ boolFlag "--collector.system" cfg.collector.system
   ++ boolFlag "--collector.volume" cfg.collector.volume
+  ++ boolFlag "--collector.disk-usage" cfg.collector.diskUsage
   ++ boolFlag "--debug" cfg.debug
   ++ boolFlag "--web.disable-exporter-metrics" cfg.web.disableExporterMetrics
   ++ lib.optionals (cfg.collector.whitelistedLabels != null) [
@@ -94,6 +95,11 @@ in
         default = null;
         description = "Enable network collector";
       };
+      diskUsage = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = "Enable disk usage collector";
+      };
       pod = mkOption {
         type = types.nullOr types.bool;
         default = null;
