From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add service: taskwarrior-web
Date: Thu, 24 Sep 2015 20:52:18 +0000
Message-ID: <10048.patch.a710ad0c7a89@nixpkgs.nixlore.dev>
In-Reply-To: <10048@nixpkgs.nixlore.dev>
References: <10048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10048/commits/a710ad0c7a89dd1011df736ac92c3e27bb4288bc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   1 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/misc/taskwarrior-web.nix | 111 ++++++++++++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 nixos/modules/services/misc/taskwarrior-web.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 0d2700a126f6..f22d0c261b0b 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -234,6 +234,7 @@
       #lxd = 210; # unused
       kibana = 211;
       xtreemfs = 212;
+      taskwarrior-web = 213;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c890eac49910..11ffed7bc199 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -224,6 +224,7 @@
   ./services/misc/sundtek.nix
   ./services/misc/svnserve.nix
   ./services/misc/synergy.nix
+  ./services/misc/taskwarrior-web.nix
   ./services/misc/uhub.nix
   ./services/misc/zookeeper.nix
   ./services/monitoring/apcupsd.nix
diff --git a/nixos/modules/services/misc/taskwarrior-web.nix b/nixos/modules/services/misc/taskwarrior-web.nix
new file mode 100644
index 000000000000..66055e6be1dd
--- /dev/null
+++ b/nixos/modules/services/misc/taskwarrior-web.nix
@@ -0,0 +1,111 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.taskwarrior-web;
+in {
+
+  options = {
+    services.taskwarrior-web = {
+      enable = mkEnableOption "taskwarrior-web service";
+
+      user = mkOption {
+        default = 'taskwarriorweb';
+        example = 'taskweb';
+        description = ''
+          User under which taskwarrior-web should run
+        '';
+        type = types.str;
+      };
+
+      host = mkOption {
+        default = '0.0.0.0';
+        example = '0.0.0.0';
+        description = ''
+          Host to listen on.
+        '';
+        type = types.str;
+      };
+
+      port = mkOption {
+        default = '5678';
+        example = '9099';
+        description = ''
+          Port.
+        '';
+        type = types.int;
+      };
+
+      appdir = mkOption {
+        default = '/tmp/taskwarrior_web/';
+        example = '/home/user/.taskwarrior_web';
+        description = ''
+          Set the app dir where files are stored
+        '';
+        type = types.str;
+      };
+
+      pidfile = mkOption {
+        default = '${appdir}/taskwarrior_web.pid';
+        example = '/tmp/.taskwarrior_web.pid';
+        description = ''
+          Set the path to the pid file
+        '';
+        type = types.str;
+      };
+
+      logfile = mkOption {
+        default = '${appdir}/taskwarrior_web.log';
+        example = '/tmp/.taskwarrior_web.log';
+        description = ''
+          Set the path to the log file
+        '';
+        type = types.str;
+      };
+
+      urlfile = mkOption {
+        default = '${appdir}/taskwarrior_web.url';
+        example = '/tmp/.taskwarrior_web.url';
+        description = ''
+          Set the path to the URL file
+        '';
+        type = types.str;
+      };
+
+    };
+
+  };
+
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.taskwarrior-web ];
+
+    systemd.services.taskwarrior-web = {
+      path = [ pkgs.taskwarrior-web ];
+
+      after = [ "network.target" "display-manager.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = ''
+          ${pkgs.taskwarrior-web/bin/task-web}  \
+          --no-launch                           \
+          --foreground                          \
+          --host ${cfg.host}                    \
+          --port ${cfg.port}                    \
+          --app-dir ${cfg.appdir}               \
+          --pid-file ${cfg.pidfile}             \
+          --log-file ${cfg.logfile}             \
+          --url-file ${cfg.urlfile}
+        ''
+
+        User = cfg.user;
+
+        ExecStop = "${pkgs.taskwarrior-web/bin/task-web} --kill";
+      };
+    };
+
+  };
+
+}
