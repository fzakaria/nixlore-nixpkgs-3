From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: Add module.
Date: Mon, 12 Sep 2016 16:31:51 +0000
Message-ID: <18515.c246406003@nixpkgs.nixlore.dev>
In-Reply-To: <18515@nixpkgs.nixlore.dev>
References: <18515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18515#issuecomment-246406003
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `prometheus-node-exporter` is fine as service name.

Some minor improvements to the service:
```
From: Alexander Ried <ried@mytum.de>
Date: Mon, 12 Sep 2016 18:24:42 +0200
Subject: [PATCH] promethues-node-exporter: improve service description

taken from https://packages.debian.org/sid/prometheus-node-exporter
---
 nixos/modules/services/monitoring/prometheus/node-exporter.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/node-exporter.nix b/nixos/modules/services/monitoring/prometheus/node-exporter.nix
index c2968d9..de08670 100644
--- a/nixos/modules/services/monitoring/prometheus/node-exporter.nix
+++ b/nixos/modules/services/monitoring/prometheus/node-exporter.nix
@@ -30,6 +30,8 @@ in {

   config = mkIf cfg.enable {
     systemd.services.prometheus-node-exporter = {
+      description = "Prometheus exporter for machine metrics";
+      unitConfig.Documentation = "https://github.com/prometheus/node_exporter";
       wantedBy = [ "multi-user.target" ];
       after    = [ "network.target" ];
       script = ''
@@ -39,6 +41,8 @@ in {
       serviceConfig = {
         User = "nobody";
         Restart  = "always";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       };
     };
   };
-- 
```
Debian also sets
```
SendSIGKILL = false
TimeoutStopSec=20s
```
but I have no idea why :disappointed:

Also they don't have the ordering `After = network.target`. Does this mean our service only starts collecting after network is available? I know that since this is a network service, having clean shutdown would be good, but collecting when no network is available might be worth the trade-off.
