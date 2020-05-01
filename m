From: "GTrunSec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update zeek services module
Date: Fri, 01 May 2020 19:38:29 +0000
Message-ID: <86494.patch.9778f6ea4b49@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494/commits/9778f6ea4b49c5177d944eb9cf38b5172999e0fc
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/monitoring/zeek.nix | 186 +++++++++++++++++++++
 2 files changed, 187 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/zeek.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 76263a321383..2e6d55721038 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -563,6 +563,7 @@
   ./services/monitoring/zabbix-agent.nix
   ./services/monitoring/zabbix-proxy.nix
   ./services/monitoring/zabbix-server.nix
+  ./services/monitoring/zeek.nix
   ./services/network-filesystems/cachefilesd.nix
   ./services/network-filesystems/davfs2.nix
   ./services/network-filesystems/drbd.nix
diff --git a/nixos/modules/services/monitoring/zeek.nix b/nixos/modules/services/monitoring/zeek.nix
new file mode 100644
index 000000000000..c2bcb67d33c6
--- /dev/null
+++ b/nixos/modules/services/monitoring/zeek.nix
@@ -0,0 +1,186 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.zeek;
+  zeek-oneshot = pkgs.writeScript "zeek-oneshot" ''
+   if [ ! -d "/var/lib/zeek/logs/current/stats.log" ];then
+   ${cfg.package}/bin/zeekctl install || true
+   rm -rf ${cfg.dataDir}/logs/current
+   mkdir -p ${cfg.dataDir}/logs/current
+   cd ${cfg.dataDir}/logs/current
+   chown root:root /var/lib/zeek/logs/current
+  ${cfg.dataDir}/scripts/run-zeek -1 -i ${cfg.interface} -U .status -p zeekctl -p zeekctl-live -p standalone -p local -p zeek local.zeek zeekctl zeekctl/standalone zeekctl/auto
+    else
+     cd ${cfg.dataDir}/logs/current
+    ${cfg.dataDir}/scripts/run-zeek -1 -i ${cfg.interface} -U .status -p zeekctl -p zeekctl-live -p standalone -p local -p zeek local.zeek zeekctl zeekctl/standalone zeekctl/auto
+  fi
+  '';
+  StandaloneConfig = ''
+  [zeek]
+  type=standalone
+  host=${cfg.listenAddress}
+  interface=${cfg.interface}
+  '';
+
+  ClusterConfig =  ''
+  [logger]
+  type=logger
+  host=localhost
+  [manager]
+  type=manager
+  host=localhost
+
+  [proxy-1]
+  type=proxy
+  host=localhost
+
+  [worker-1]
+  type=worker
+  host=localhost
+  interface=eth0
+
+  [worker-2]
+  type=worker
+  host=localhost
+  interface=eth0
+  '';
+
+  NodeConf = pkgs.writeText "node.cfg" (if cfg.standalone then  StandaloneConfig else cfg.extraConfig);
+  NetworkConf = pkgs.writeText "networks.cfg" cfg.network;
+
+  PreShell = pkgs.writeScript "Pre-runZeek" ''
+    if [ ! -d "/var/lib/zeek/logs" ];then
+      mkdir -p  /var/lib/zeek/logs
+     chown root:root /var/lib/zeek/logs
+      fi
+    if [ ! -d "/var/lib/zeek/spool" ];then
+      mkdir -p  /var/lib/zeek/spool
+     chown root:root /var/lib/zeek/spool
+      fi
+    if [ ! -d "/var/lib/zeek/etc" ];then
+      mkdir -p  /var/lib/zeek/etc
+     chown root:root /var/lib/zeek/etc
+      fi
+    if [ ! -d "/var/lib/zeek/scripts" ];then
+      mkdir -p  /var/lib/zeek/scripts
+     chown root:root /var/lib/zeek/scripts
+      fi
+    if [ ! -d "/var/lib/zeek/policy" ];then
+      mkdir -p  /var/lib/zeek/policy
+     chown root:root /var/lib/zeek/policy
+      fi
+
+   ln -sf ${NodeConf} /var/lib/zeek/etc/node.cfg
+   ln -sf ${NetworkConf} /var/lib/zeek/etc/networks.cfg
+   if [ ! -d "/var/lib/zeek/scripts/helpers" ];then
+   cp -r ${cfg.package}/share/zeekctl/scripts/helpers /var/lib/zeek/scripts/
+   cp -r ${cfg.package}/share/zeekctl/scripts/postprocessors /var/lib/zeek/scripts/
+   fi
+   cp -r ${cfg.package}/share/zeek/site/local.zeek /var/lib/zeek/policy
+   for i in  run-zeek crash-diag         expire-logs        post-terminate     run-zeek-on-trace  stats-to-csv        check-config       expire-crash       make-archive-name  run-zeek           set-zeek-path             archive-log        delete-log     send-mail
+   do
+   ln -sf ${cfg.package}/share/zeekctl/scripts/$i /var/lib/zeek/scripts/
+   done
+
+        ${optionalString (cfg.privateScript != null)
+          "echo \"${cfg.privateScript}\" >> ${cfg.dataDir}/policy/local.zeek"
+         }
+'';
+in {
+
+  options.services.zeek = {
+    enable = mkOption {
+      description = "Whether to enable zeek.";
+      default = false;
+      type = types.bool;
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/zeek";
+      description = ''
+        Data directory for zeek. Do not change
+      '';
+    };
+
+    package = mkOption {
+      description = "Zeek package to use.
+             enable zeek plugin set name to true;
+            pkgs.zeek.override{ KafkaPlugin = true; PostgresqlPlugin = true; Http2Plugin = true;}";
+      default = pkgs.zeek;
+      defaultText = "pkgs.zeek";
+      type = types.package;
+    };
+
+    standalone = mkOption {
+      description = "Whether to enable zeek Standalone mode";
+      default = true;
+      type = types.bool;
+    };
+
+
+    interface = mkOption {
+      description = "Zeek listen address.";
+      default = "eth0";
+      type = types.str;
+    };
+
+    listenAddress = mkOption {
+      description = "Zeek listen address.";
+      default = "localhost";
+      type = types.str;
+    };
+
+    network = mkOption {
+      description = "Zeek network configuration.";
+      default = ''
+      # List of local networks in CIDR notation, optionally followed by a
+      # descriptive tag.
+      # For example, "10.0.0.0/8" or "fe80::/64" are valid prefixes.
+
+      10.0.0.0/8          Private IP space
+      172.16.0.0/12       Private IP space
+      192.168.0.0/16      Private IP space
+      '';
+      type = types.str;
+    };
+
+    privateScript = mkOption {
+      description = "Zeek load private script path";
+      default ="";
+      type = types.str;
+    };
+
+    extraConfig = mkOption {
+      type = types.lines;
+      default = ClusterConfig;
+      description = "Zeek cluster configuration.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.zeek = {
+      description = "Zeek Daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package pkgs.gawk pkgs.gzip ];
+      preStart = ''
+        ${pkgs.bash}/bin/bash ${PreShell}
+        '';
+      serviceConfig = {
+        ExecStart = mkIf cfg.standalone ''
+         ${pkgs.bash}/bin/bash ${zeek-oneshot}
+          '';
+        ExecStop  = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
+        User = "root";
+        PrivateTmp="yes";
+        PrivateDevices="yes";
+        RuntimeDirectory = "zeek";
+        RuntimeDirectoryMode = "0755";
+        LimitNOFILE = "30000";
+      };
+    };
+  };
+}
