From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add burp-client and burp server services to nixos
Date: Fri, 06 May 2016 13:41:28 +0000
Message-ID: <15268.patch.d949ed715c42@nixpkgs.nixlore.dev>
In-Reply-To: <15268@nixpkgs.nixlore.dev>
References: <15268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15268/commits/d949ed715c424dd2d3ce34ea714c5e8d4193f65f
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +
 nixos/modules/services/backup/burp-client.nix | 60 ++++++++++++++
 nixos/modules/services/backup/burp-server.nix | 78 +++++++++++++++++++
 3 files changed, 140 insertions(+)
 create mode 100644 nixos/modules/services/backup/burp-client.nix
 create mode 100644 nixos/modules/services/backup/burp-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b92361f628be..7d1da75da943 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -110,6 +110,8 @@
   ./services/audio/mopidy.nix
   ./services/backup/almir.nix
   ./services/backup/bacula.nix
+  ./services/backup/burp-client.nix
+  ./services/backup/burp-server.nix
   ./services/backup/crashplan.nix
   ./services/backup/mysql-backup.nix
   ./services/backup/postgresql-backup.nix
diff --git a/nixos/modules/services/backup/burp-client.nix b/nixos/modules/services/backup/burp-client.nix
new file mode 100644
index 000000000000..1fcf92560e00
--- /dev/null
+++ b/nixos/modules/services/backup/burp-client.nix
@@ -0,0 +1,60 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.burpClient;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.burpClient = {
+
+      enable = mkEnableOption "Enable burp client";
+
+      configFile = mkOption {
+        type = types.path;
+        default = "/etc/burp/burp.conf";
+        description = "Path to the burp config file. You need to provide a fully working configuration file yourself.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.burp;
+        example = literalExample "pkgs.burp";
+        description = ''burp package to use.'';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.burpClient.enable {
+
+    systemd.timers.burpClient = {
+      description = "burp client timer";
+
+      wantedBy = [ "timers.target" ];
+      after = [ "network.target" ];
+
+      timerConfig.OnBootSec = "10m";
+      timerConfig.OnUnitInactiveSec = "20m";
+      timerConfig.Unit = "burpClient.service";
+
+    };
+    systemd.services.burpClient = {
+      description = "burp client";
+      serviceConfig.ExecStart = "${cfg.package}/bin/burp -a t -c ${toString cfg.configFile}";
+    };
+  
+  };
+
+}
diff --git a/nixos/modules/services/backup/burp-server.nix b/nixos/modules/services/backup/burp-server.nix
new file mode 100644
index 000000000000..e9e216e764d2
--- /dev/null
+++ b/nixos/modules/services/backup/burp-server.nix
@@ -0,0 +1,78 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.burpServer;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.burpServer = {
+
+      enable = mkEnableOption "Enable burp server and open port 4971 in firewall";
+
+      configFile = mkOption {
+        default = "/etc/burp/burp-server.conf";
+        type = types.path;
+        description = "Path to the burp server config file. You need to provide a fully working configuration file and setup all paths yourself. burp will be start as user burp with group burp and tcp port 4971 will be opened in the firewall. Ensure that you have setup the configuration accordingly.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.burp;
+        example = literalExample "pkgs.burp";
+        description = ''burp package to use.'';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.burpServer.enable {
+
+    users.extraUsers.burp = {
+      group = "burp";
+      isSystemUser = true;
+      description = "burp server user";
+    };
+
+    users.extraGroups.burp = {
+      name = "burp";
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.burp = {
+      description = "burp server";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/burp -F -c ${toString cfg.configFile}";
+        User = "burp";
+        Group = "burp";
+	# Hardening
+	PrivateTmp = "yes";
+	DevicePolicy = "closed";
+	NoNewPrivileges = "yes";
+	ProtectSystem = "yes";
+	# To be added when there's also a config generator included and the paths are known...
+	#ReadWriteDirectories = "/var/spool/burp /etc/burp/CA";
+      };
+
+    };
+  
+    networking.firewall.allowedTCPPorts = [ 4971 ];
+  };
+
+}
