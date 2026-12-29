From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: fix PIDFile
Date: Tue, 29 Dec 2026 16:27:11 +0000
Message-ID: <608999.patch.87f4bec37315@nixpkgs.nixlore.dev>
In-Reply-To: <608999@nixpkgs.nixlore.dev>
References: <608999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608999/commits/87f4bec37315daf2eed2cc6d6bca8ebd7a983ffd
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/monitoring/librenms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 8c931b3f627c..837026119b7c 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -511,7 +511,7 @@ in
         Group = cfg.group;
         LimitNOFILE = 16384;
         RuntimeDirectory = "rrdcached";
-        PidFile = "/run/rrdcached/rrdcached.pid";
+        PIDFile = "/run/rrdcached/rrdcached.pid";
         # rrdcached params from https://docs.librenms.org/Extensions/Distributed-Poller/#config-sample
         ExecStart = "${pkgs.rrdtool}/bin/rrdcached -l 0:42217 -R -j ${cfg.dataDir}/rrdcached-journal/ -F -b ${cfg.dataDir}/rrd -B -w 1800 -z 900 -p /run/rrdcached/rrdcached.pid";
       };
