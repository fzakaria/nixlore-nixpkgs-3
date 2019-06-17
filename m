From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-node-exporter.service does not start
Date: Mon, 17 Jun 2019 22:55:20 +0000
Message-ID: <63383.c502880498@nixpkgs.nixlore.dev>
In-Reply-To: <63383@nixpkgs.nixlore.dev>
References: <63383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63383#issuecomment-502880498
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd's actual problem was with the backslashes in the unit file:

```
# cat /nix/store/jj302ck3xrvzx50z625k9g4ghjklcph4-system-units/multi-user.target.wants/prometheus-node-exporter.service
[Unit]
After=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/fnr9mys8l5224sqc7vgisgb66s5429f4-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/i4r7xx7sj1bjgvj9p6dv59f1mb329ivw-coreutils-8.31/bin:/nix/store/dbbvnc30cjg8hdy77b2xhvsbwjkn3b8q-findutils-4.6.0/bin:/nix/store/22zkpn538ji8b3382syvs1kd3c34909v-gnugrep-3.3/bin:/nix/store/87wqi5b61fb90kgz95vbiwhdymfnw8q7-gnused-4.7/bin:/nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/bin:/nix/store/i4r7xx7sj1bjgvj9p6dv59f1mb329ivw-coreutils-8.31/sbin:/nix/store/dbbvnc30cjg8hdy77b2xhvsbwjkn3b8q-findutils-4.6.0/sbin:/nix/store/22zkpn538ji8b3382syvs1kd3c34909v-gnugrep-3.3/sbin:/nix/store/87wqi5b61fb90kgz95vbiwhdymfnw8q7-gnused-4.7/sbin:/nix/store/xiavn31baym29hkskbfd17vi6s8697dv-systemd-242/sbin"
Environment="TZDIR=/nix/store/9lyxln5y04lj5vg7npzvid0f8ampva1s-tzdata-2019a/share/zoneinfo"



ExecStart=/nix/store/k1bxyv3nidhb2i757gkpv6f8dclr3ra5-node_exporter-0.17.0-bin/bin/node_exporter \
   \
   \
  --web.listen-address 0.0.0.0:9100 \


Group=nobody
PrivateTmp=true
Restart=always
RuntimeDirectory=prometheus-node-exporter
User=nobody
WorkingDirectory=/tmp
```

Putting everything on one line appears to fix it:

```patch
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
index ee7bf39f199..f03c6a1b9e7 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/node.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
@@ -29,11 +29,7 @@ in
     serviceConfig = {
       RuntimeDirectory = "prometheus-node-exporter";
       ExecStart = ''
-        ${pkgs.prometheus-node-exporter}/bin/node_exporter \
-          ${concatMapStringsSep " " (x: "--collector." + x) cfg.enabledCollectors} \
-          ${concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors} \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-          ${concatStringsSep " \\\n  " cfg.extraFlags}
+        ${pkgs.prometheus-node-exporter}/bin/node_exporter ${concatMapStringsSep " " (x: "--collector." + x) cfg.enabledCollectors} ${concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors} --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
     };
   };
```
