From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rundeck-service: init at 2.6.2
Date: Fri, 22 Jan 2016 13:20:03 +0000
Message-ID: <12544.patch.a276e6f84430@nixpkgs.nixlore.dev>
In-Reply-To: <12544@nixpkgs.nixlore.dev>
References: <12544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12544/commits/a276e6f84430ccb564f5ebb227d5db53b5fed3ff
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-servers/rundeck/default.nix  | 131 ++++++++++++++++++
 2 files changed, 132 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/rundeck/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ff61877c23d..f1beff73bbe9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -422,6 +422,7 @@
   ./services/web-servers/lighttpd/gitweb.nix
   ./services/web-servers/nginx/default.nix
   ./services/web-servers/phpfpm.nix
+  ./services/web-servers/rundeck/default.nix
   ./services/web-servers/shellinabox.nix
   ./services/web-servers/tomcat.nix
   ./services/web-servers/uwsgi.nix
diff --git a/nixos/modules/services/web-servers/rundeck/default.nix b/nixos/modules/services/web-servers/rundeck/default.nix
new file mode 100644
index 000000000000..ff9352a8da2e
--- /dev/null
+++ b/nixos/modules/services/web-servers/rundeck/default.nix
@@ -0,0 +1,131 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.rundeck;
+in {
+  options = {
+    services.rundeck = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable the rundeck job launcher service.
+        '';
+      };
+
+      user = mkOption {
+        default = "rundeck";
+        type = types.str;
+        description = ''
+          User the rundeck server should execute under.
+        '';
+      };
+
+      group = mkOption {
+        default = "rundeck";
+        type = types.str;
+        description = ''
+          If the default user "rundeck" is configured then this is the primary
+          group of that user.
+        '';
+      };
+
+      extraGroups = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "wheel" "dialout" ];
+        description = ''
+          List of extra groups that the "rundeck" user should be a part of.
+        '';
+      };
+
+      home = mkOption {
+        default = "/var/lib/rundeck";
+        type = types.path;
+        description = ''
+          The path to use as RUNDECK_HOME. If the default user "rundeck" is configured then
+          this is the home of the "rundeck" user.
+        '';
+      };
+
+      listenAddress = mkOption {
+        default = "0.0.0.0";
+        example = "localhost";
+        type = types.str;
+        description = ''
+          Specifies the bind address on which the rundeck HTTP interface listens.
+          The default is the wildcard address.
+        '';
+      };
+
+      port = mkOption {
+        default = 4440;
+        type = types.int;
+        description = ''
+          Specifies port number on which the rundeck HTTP interface listens.
+          The default is 4440.
+        '';
+      };
+
+      prefix = mkOption {
+        default = "";
+        example = "/rundeck";
+        type = types.str;
+        description = ''
+          Specifies a urlPrefix to use with rundeck.
+          If the example /rundeck is given, the rundeck server will be
+          accessible using localhost:8080/rundeck.
+        '';
+      };
+
+      packages = mkOption {
+        default = [ pkgs.stdenv pkgs.git pkgs.jdk config.programs.ssh.package pkgs.nix ];
+        type = types.listOf types.package;
+        description = ''
+          Packages to add to PATH for the rundeck process.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.extraGroups = optional (cfg.group == "rundeck") {
+      name = "rundeck";
+    };
+
+    users.extraUsers = optional (cfg.user == "rundeck") {
+      name = "rundeck";
+      description = "rundeck user";
+      createHome = true;
+      home = cfg.home;
+      group = cfg.group;
+      extraGroups = cfg.extraGroups;
+      useDefaultShell = true;
+    };
+
+    systemd.services.rundeck = {
+      description = "rundeck job scheduler";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = cfg.packages;
+
+      script = ''
+        ${pkgs.jdk}/bin/java -jar -Dserver.http.host=${cfg.listenAddress} \
+                                  -Dserver.http.port=${toString cfg.port} \
+                                  -Dserver.web.context=${cfg.prefix}      \
+                                  ${pkgs.rundeck} --basedir ${cfg.home}
+      '';
+
+      postStart = ''
+        until ${pkgs.curl}/bin/curl -s -L ${cfg.listenAddress}:${toString cfg.port}${cfg.prefix} ; do
+          sleep 10
+        done
+      '';
+
+      serviceConfig = {
+        User = cfg.user;
+      };
+    };
+  };
+}
