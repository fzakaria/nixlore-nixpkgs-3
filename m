From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added beanstalkd module
Date: Sun, 16 Aug 2015 19:40:03 +0000
Message-ID: <9285.patch.54e6ab041717@nixpkgs.nixlore.dev>
In-Reply-To: <9285@nixpkgs.nixlore.dev>
References: <9285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9285/commits/54e6ab041717bcce0181245d6cca06bf05a53446
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/queue/beanstalkd.nix | 75 +++++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 nixos/modules/services/queue/beanstalkd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 733f3c5d853d..df3a104221d3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -356,6 +356,7 @@
   ./services/networking/zerotierone.nix
   ./services/networking/znc.nix
   ./services/printing/cupsd.nix
+  ./services/queue/beanstalkd.nix
   ./services/scheduling/atd.nix
   ./services/scheduling/chronos.nix
   ./services/scheduling/cron.nix
diff --git a/nixos/modules/services/queue/beanstalkd.nix b/nixos/modules/services/queue/beanstalkd.nix
new file mode 100644
index 000000000000..9609042cbd01
--- /dev/null
+++ b/nixos/modules/services/queue/beanstalkd.nix
@@ -0,0 +1,75 @@
+{ config, pkgs, lib, ... }: 
+
+with lib;
+
+let
+    cfg = config.services.beanstalkd;
+in
+{
+    options = {
+        services.beanstalkd = {
+            enable = mkEnableOption "beanstalkd, a simple, fast work queue";
+
+            bindAddress = mkOption {
+                type = types.string;
+                default = "127.0.0.1";
+                example = "0.0.0.0";
+                description = ''
+                    Listen on address.
+                '';
+            };
+
+            port = mkOption {
+                type = types.int;
+                default = 11300;
+                description = ''
+                    Listen on port.
+                '';
+            };
+
+            dataDir = mkOption {
+                type = types.path;
+                default = "/var/lib/beanstalkd";
+                description = ''
+                    Data directory for beanstalkd.
+                '';
+            };
+
+            extraParams = mkOption {
+                type = types.string;
+                default = "";
+                description = ''
+                    Extra command line parameters for beanstalkd.
+                '';
+            };
+        };
+    };
+
+
+    config = mkIf config.services.beanstalkd.enable {
+        systemd.services.beanstalkd = {
+            description = "Beanstalkd is a simple, fast work queue.";
+
+            after = [ "network.target" ];
+
+            wantedBy = [ "multi-user.target" ];
+
+            serviceConfig = {
+                ExecStart = "${pkgs.beanstalkd}/bin/beanstalkd" +
+                    " -b ${cfg.dataDir}" +
+                    " -l ${cfg.bindAddress}" +
+                    " -p ${toString cfg.port}" +
+                    " ${cfg.extraParams}";
+                User = "nobody";
+                Group = "nogroup";
+                PermissionsStartOnly = true;
+            };
+
+            # TODO: Move users to configuration?
+            preStart = ''
+                mkdir -m 0700 -p ${cfg.dataDir}
+                chown -R nobody:nogroup ${cfg.dataDir}
+            '';
+        };
+    };
+}
