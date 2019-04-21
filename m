From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos: add discourse service
Date: Sun, 21 Apr 2019 19:58:04 +0000
Message-ID: <59981.patch.75fe04ef94fa@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981/commits/75fe04ef94fa845a6596ed03f6599005938986bd
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/discourse.nix | 120 ++++++++++++++++++
 nixos/tests/discourse.nix                     |  41 ++++++
 pkgs/servers/web-apps/discourse/update.nix    |  10 +-
 4 files changed, 168 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/discourse.nix
 create mode 100644 nixos/tests/discourse.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ba61ac364b1c..7a4fefe367eb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -750,6 +750,7 @@
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/codimd.nix
+  ./services/web-apps/discourse.nix
   ./services/web-apps/documize.nix
   ./services/web-apps/frab.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
new file mode 100644
index 000000000000..2b3732ebb40a
--- /dev/null
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -0,0 +1,120 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.discourse;
+
+  bundle = "${cfg.package}/share/discourse/bin/bundle";
+
+in
+
+{
+  options = {
+    services.discourse = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the Discourse service.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.discourse;
+        defaultText = "pkgs.discourse";
+        description = ''
+          Which Discourse package to use.
+        '';
+        example = "pkgs.discourse.override { ruby = pkgs.ruby_2_5; }";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 3000;
+        description = "Port on which Discourse is ran.";
+      };
+
+      stateDir = mkOption {
+        type = types.str;
+        default = "/var/lib/discourse";
+        description = "The state directory, logs and plugins are stored here.";
+      };
+
+      database = {
+
+        host = mkOption {
+          type = types.str;
+          default = (if cfg.database.socket != null then "localhost" else "127.0.0.1");
+          description = "Database host address.";
+        };
+
+        port = mkOption {
+          type = types.int;
+          default = 5432;
+          description = "Database host port.";
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = "discourse";
+          description = "Database name.";
+        };
+
+        user = mkOption {
+          type = types.str;
+          default = "discourse";
+          description = "Database user.";
+        };
+
+        password = mkOption {
+          type = types.str;
+          default = "";
+          description = ''
+            The password corresponding to <option>database.user</option>.
+            Warning: this is stored in cleartext in the Nix store!
+            Use <option>database.passwordFile</option> instead.
+          '';
+        };
+
+        passwordFile = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "/run/keys/discourse-dbpassword";
+          description = ''
+            A file containing the password corresponding to
+            <option>database.user</option>.
+          '';
+        };
+
+        socket = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "/run/postgresql";
+          description = "Path to the unix socket file to use for authentication.";
+        };
+      };
+
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.discourse = {
+      after = [ "network.target" "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+      environment.RAILS_ENV = "production";
+      environment.RAILS_CACHE = "${cfg.stateDir}/cache";
+
+      serviceConfig = {
+        Type = "simple";
+        # User = cfg.user;
+        # Group = cfg.group;
+        TimeoutSec = "300";
+        WorkingDirectory = "${cfg.package}/share/discourse";
+        ExecStart="${bundle} exec rails server webrick -e production -p ${toString cfg.port} -P '${cfg.stateDir}/discourse.pid'";
+      };
+
+    };
+  };
+
+}
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
new file mode 100644
index 000000000000..8fdd523ae7d1
--- /dev/null
+++ b/nixos/tests/discourse.nix
@@ -0,0 +1,41 @@
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../.. { inherit system config; }
+}:
+
+with import ../lib/testing.nix { inherit system pkgs; };
+with pkgs.lib;
+
+makeTest {
+  machine =
+    { config, pkgs, ... }:
+    {
+      # services.mysql.enable = true;
+      # services.mysql.package = pkgs.mariadb;
+      # services.mysql.ensureDatabases = [ "redmine" ];
+      # services.mysql.ensureUsers = [
+      #   { name = "redmine";
+      #     ensurePermissions = { "redmine.*" = "ALL PRIVILEGES"; };
+      #   }
+      # ];
+
+      services.discourse.enable = true;
+      # services.redmine.package = package;
+      # services.redmine.database.socket = "/run/mysqld/mysqld.sock";
+      # services.redmine.plugins = {
+      #   redmine_env_auth = pkgs.fetchurl {
+      #     url = https://github.com/Intera/redmine_env_auth/archive/0.7.zip;
+      #     sha256 = "1xb8lyarc7mpi86yflnlgyllh9hfwb9z304f19dx409gqpia99sc";
+      #   };
+      # };
+
+    };
+
+  testScript = ''
+    startAll;
+
+    $machine->waitForUnit('discourse.service');
+    $machine->waitForOpenPort('3000');
+    $machine->succeed("curl --fail http://localhost:3000/");
+  '';
+}
diff --git a/pkgs/servers/web-apps/discourse/update.nix b/pkgs/servers/web-apps/discourse/update.nix
index 6688b93b4013..a4028ff227fe 100644
--- a/pkgs/servers/web-apps/discourse/update.nix
+++ b/pkgs/servers/web-apps/discourse/update.nix
@@ -25,11 +25,13 @@ let
 in writeScript "update-discourse" ''
   #!${runtimeShell}
   PATH=${binPath}
+c
+  touch o
 
-  tags=`curl --silent https://api.github.com/repos/discourse/discourse/git/refs/tags`
-  version=`echo $tags | jq -r '.[] | .ref' | sort --version-sort | tail -1 | grep -oP "^refs/tags/v\K.*"`
+  # tags=`curl --silent https://api.github.com/repos/discourse/discourse/git/refs/tags`
+  # version=`echo $tags | jq -r '.[] | .ref' | sort --version-sort | tail -1 | grep -oP "^refs/tags/v\K.*"`
 
-  hash=`nix-prefetch-url --unpack "https://github.com/discourse/discourse/archive/v''${version}.tar.gz"`
+  # hash=`nix-prefetch-url --unpack "https://github.com/discourse/discourse/archive/v''${version}.tar.gz"`
 
-  update-source-version discourse "''${version}" "''${hash}"
+  # update-source-version discourse "''${version}" "''${hash}"
 ''
