From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] promeutheus.nginxExporter: add improvements
Date: Mon, 26 Dec 2016 06:22:47 +0000
Message-ID: <21422.patch.4b948adf7f66@nixpkgs.nixlore.dev>
In-Reply-To: <21422@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422/commits/4b948adf7f6662bb5239b1ad32bfc625ceccec77
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - use ExecStart and ExecReload
 - add extraFlags
---
 .../monitoring/prometheus/nginx-exporter.nix  | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/nginx-exporter.nix b/nixos/modules/services/monitoring/prometheus/nginx-exporter.nix
index 923b6db74107..8aa0184e53ad 100644
--- a/nixos/modules/services/monitoring/prometheus/nginx-exporter.nix
+++ b/nixos/modules/services/monitoring/prometheus/nginx-exporter.nix
@@ -33,6 +33,14 @@ in {
           Can be enabled with services.nginx.statusPage = true.
         '';
       };
+
+      extraFlags = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          Extra commandline options when launching the nginx exporter.
+        '';
+      };
     };
   };
 
@@ -40,18 +48,22 @@ in {
     networking.firewall.allowedTCPPorts = [ cfg.port ];
 
     systemd.services.prometheus-nginx-exporter = {
-      wantedBy = [ "multi-user.target" ];
       after = [ "network.target" "nginx.service" ];
-      script = ''
-        ${pkgs.prometheus-nginx-exporter.bin}/bin/nginx_exporter \
-          -telemetry.address ${cfg.listenAddress}:${toString cfg.port} \
-          -nginx.scrape_uri ${cfg.scrapeUri}
-      '';
+      description = "Prometheus exporter for nginx metrics";
+      unitConfig.Documentation = "https://github.com/discordianfish/nginx_exporter";
+      wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         User = "nobody";
         Restart  = "always";
         PrivateTmp = true;
         WorkingDirectory = /tmp;
+        ExecStart = ''
+          ${pkgs.prometheus-nginx-exporter}/bin/nginx_exporter \
+            -nginx.scrape_uri '${cfg.scrapeUri}' \
+            -telemetry.address ${cfg.listenAddress}:${toString cfg.port} \
+            ${concatStringsSep " \\\n  " cfg.extraFlags}
+        '';
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       };
     };
   };
