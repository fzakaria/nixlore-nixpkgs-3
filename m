From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/clarissa: init
Date: Fri, 27 Sep 2019 15:48:23 +0000
Message-ID: <69660.patch.276ec9547a32@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660/commits/276ec9547a32d12bc34525610377e883a83a3888
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/clarissa.nix  | 180 ++++++++++++++++++
 2 files changed, 181 insertions(+)
 create mode 100644 nixos/modules/services/networking/clarissa.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0537dbf3ad1c..a72291b865f6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1007,6 +1007,7 @@
   ./services/networking/cloudflare-dyndns.nix
   ./services/networking/cloudflared.nix
   ./services/networking/cloudflare-warp.nix
+  ./services/networking/clarissa.nix
   ./services/networking/cntlm.nix
   ./services/networking/connman.nix
   ./services/networking/consul.nix
diff --git a/nixos/modules/services/networking/clarissa.nix b/nixos/modules/services/networking/clarissa.nix
new file mode 100644
index 000000000000..72fb88abd682
--- /dev/null
+++ b/nixos/modules/services/networking/clarissa.nix
@@ -0,0 +1,180 @@
+{ config, lib, pkgs, ...}:
+
+with lib;
+
+let
+
+  cfg = config.services.clarissa;
+
+in {
+
+  options.services.clarissa = {
+
+    enable = mkEnableOption ("The network census daemon.");
+
+    will = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to leave a will file.";
+    };
+
+    quiet = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether not to nag timed out entries.";
+    };
+
+    buffer = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to buffer the captured packets (not use immediate mode).";
+    };
+
+    promiscuous = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Whether to set the used interface to promiscuous mode.";
+    };
+
+    nags = mkOption {
+      type = types.ints.unsigned;
+      default = 4;
+      description = "How many times to send a frame to a timed out entry.";
+    };
+
+    timeout = mkOption {
+      type = types.ints.unsigned;
+      default = 5000;
+      description = "Time in ms to wait before nagging or culling an entry.";
+    };
+
+    interval = mkOption {
+      type = types.ints.unsigned;
+      default = 1250;
+      description = "How often to nag and cull the list entries (in ms).";
+    };
+
+    outputInterval = mkOption {
+      type = types.ints.unsigned;
+      default = 0;
+      description = "How often to update the outputFile.";
+    };
+
+    subnet = mkOption {
+      type = types.str;
+      default = "";
+      example = "192.168.0.0/16";
+      description = "Subnet to filter frames by (in CIDR notation).";
+    };
+
+    socket = mkOption {
+      type = types.str;
+      default = "";
+      example = "/var/run/clar/[dev]_[subnet]-[mask]";
+      description = "Full path to the output socket.";
+    };
+
+    interface = mkOption {
+      type = types.str;
+      default = "";
+      example = "eth0";
+      description = "Network interface to use instead of the automatically selected one.";
+    };
+
+    outputFile = mkOption {
+      type = types.str;
+      default = "";
+      example = "/var/run/clar/[dev_[subnet]-[mask].clar";
+      description = "Overwrite the default generated filename.";
+    };
+
+    extraOptions = mkOption {
+      type = types.str;
+      default = "";
+      example = "-vvv";
+      description = "Additional options passed to the command.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    users = {
+      users.clarissa = {
+        home = "/var/lib/clar";
+        isSystemUser = true;
+        group = "clarissa";
+        description = "network census daemon user";
+      };
+      groups.clarissa = { };
+    };
+
+    systemd.services.clarissa = {
+      description = "the network census daemon";
+      documentation = [ "man:clarissa(8)" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      postStop = "rm -f /var/lib/clar/*";
+      serviceConfig = rec {
+        User = "clarissa";
+        Group = "clarissa";
+        Restart = "always";
+        RestartSec = 1;
+        StartLimitBurst = 10;
+        ExecStart = "${pkgs.clarissa}/bin/clarissa "
+          + "--nags ${toString cfg.nags} "
+          + "--timeout ${toString cfg.timeout} "
+          + "--interval ${toString cfg.interval} "
+          + "--output_interval ${toString cfg.outputInterval} "
+          + (optionalString cfg.will "--will ")
+          + (optionalString cfg.quiet "--quiet ")
+          + (optionalString cfg.buffer "--buffer ")
+          + (optionalString (!cfg.promiscuous) "--abstemious ")
+          + (optionalString (cfg.subnet != "") "--cidr ${cfg.subnet} ")
+          + (optionalString (cfg.socket != "") "--socket ${cfg.socket} ")
+          + (optionalString (cfg.interface != "") "--interface ${cfg.interface} ")
+          + (optionalString (cfg.outputFile != "") "--output_file ${cfg.outputFile} ")
+          + "${cfg.extraOptions} ";
+        TimeoutStopSec = 7;
+
+        RuntimeDirectory = "clar";
+        StateDirectory = "clar";
+        AmbientCapabilities = [ "CAP_NET_RAW" ]
+          ++ optionals (cfg.promiscuous) [ "CAP_NET_ADMIN" ];
+        CapabilityBoundingSet = AmbientCapabilities;
+        IPAddressDeny= "any";
+        IPAddressAllow = [ "10.0.0.0/8" "172.16.0.0/12" "192.168.0.0/16" "fd00::/8" ];
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RemoveIPC = true;
+
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = false; # not sure why the service fails with this on true
+
+        ProtectSystem = "strict";
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectProc = "noaccess"; # somehow still shows up as 0.1 exposure but no description
+        ProcSubset = "pid";
+
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" "AF_PACKET" ];
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+
+        SystemCallFilter = [ "~@clock" "~@cpu-emulation" "~@debug" "~@module" "~@mount" "~@obsolete" "~@privileged" "~@ra" "-io" "~@reboot" "~@resources" "~@swap" ];
+        SystemCallArchitectures = "native";
+
+        UMask = "133";
+
+      };
+    };
+  };
+}
