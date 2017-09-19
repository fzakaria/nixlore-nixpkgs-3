From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/icinga2: add service module
Date: Tue, 19 Sep 2017 21:13:01 +0000
Message-ID: <29577.patch.c37979331559@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577/commits/c379793315597db585326ad0a3e1b115466e3b2a
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/monitoring/icinga2.nix | 77 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/icinga2.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ce6fea445c38..1d1fc2eaf99e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -359,6 +359,7 @@
   ./services/monitoring/graphite.nix
   ./services/monitoring/hdaps.nix
   ./services/monitoring/heapster.nix
+  ./services/monitoring/icinga2.nix
   ./services/monitoring/longview.nix
   ./services/monitoring/monit.nix
   ./services/monitoring/munin.nix
diff --git a/nixos/modules/services/monitoring/icinga2.nix b/nixos/modules/services/monitoring/icinga2.nix
new file mode 100644
index 000000000000..4cfbde21534c
--- /dev/null
+++ b/nixos/modules/services/monitoring/icinga2.nix
@@ -0,0 +1,77 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.icinga2;
+  environment = pkgs.writeText "icinga-env" ''
+    DAEMON=${pkgs.icinga2}/sbin/icinga2
+    ICINGA2_CONFIG_FILE=/etc/icinga2/icinga2.conf
+    ICINGA2_RUN_DIR=/var/run
+    ICINGA2_STATE_DIR=/var/icinga2
+    ICINGA2_PID_FILE=$ICINGA2_RUN_DIR/icinga2/icinga2.pid
+    ICINGA2_ERROR_LOG=
+    ICINGA2_STARTUP_LOG=
+    ICINGA2_LOG=
+    ICINGA2_USER=${cfg.user}
+    ICINGA2_GROUP=${cfg.group}
+    ICINGA2_COMMAND_GROUP=${cfg.cmdgroup}
+  '';
+in {
+  ###### interface
+
+  options = {
+
+    services.icinga2 = {
+      enable = mkEnableOption "icinga2";
+      user = mkOption {
+        type = types.str;
+        default = "icinga";
+        description = "User account under which icinga2 runs.";
+      };
+      group = mkOption {
+        type = types.str;
+        default = "icinga";
+        description = "group under which icinga2 runs.";
+      };
+      cmdgroup = mkOption {
+        type = types.str;
+        default = "icingacmd";
+        description = "Command group for icinga2";
+      };
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+
+    users.extraUsers.icinga2 = {
+      name = cfg.user;
+      description = "icinga2 service user";
+    };
+    users.groups.icinga2 = {
+      name = cfg.group;
+    };
+    users.groups.icingacmd = {
+      name = cfg.cmdgroup;
+    };
+
+    systemd.services.icinga2 = {
+      description = "icinga2 service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "forking";
+        EnvironmentFile = environment;
+        ExecStart = "${pkgs.icinga2}/bin/icinga2 daemon -d";
+        ExecReload = "${pkgs.icinga2}/lib/icinga2/safe-reload ${environment}";
+        PIDFile = "/var/run/icinga2/icinga2.pid";
+        TimeoutStartSec="30m";
+        User = cfg.user;
+      };
+    };
+  };
+}
