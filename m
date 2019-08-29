From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] New version
Date: Thu, 29 Aug 2019 00:44:26 +0000
Message-ID: <67664.patch.4d1ad252f1c6@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/4d1ad252f1c682e9d53b963beb4d10c1ffadbd2d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 310 ++++++++++++------
 1 file changed, 211 insertions(+), 99 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index e89c244f1a76..3c7a76f3e481 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -2,157 +2,269 @@
 let
   cfg = config.services.invidious;
 
-  # Default from https://github.com/kemalcr/kemal/blob/15022c25b824ecbfe465862bfa8a8e37a4b6ab40/src/kemal/config.cr#L31
-  port = cfg.settings.external_port or 3000;
+  # TODO: Add a test
 
-  databaseUser = "kemal";
-  databaseName = "invidious";
+  inherit ((import ../../../../lib).types) oneOf;
 
-  # TODO: Automatic db cleanup as described in https://github.com/omarroth/invidious/wiki/Database-Information-and-Maintenance
-  # TODO: Add a test
-  # TODO: Detect rollbacks, warn for potential problems
+  serviceConfig = {
 
-  workingDir = pkgs.runCommandNoCC "invidious-config" {
-    config = builtins.toJSON cfg.settings;
-    passAsFile = "config";
-  } ''
-    mkdir -p $out/config
-    mv "$configPath" $out/config/config.yml
-  '';
+    services.invidious.settings = {
+      # These defaults are needed because otherwise invidious doesn't start
+      channel_threads = lib.mkDefault 1;
+      feed_threads = lib.mkDefault 1;
+      full_refresh = lib.mkDefault false;
 
-in {
+      # The cfg.port option is provided such that the value can be used to open
+      # the port in the firewall or be forwarded to with a web server
+      external_port = lib.mkDefault cfg.port;
 
-  options.services.invidious = {
-    enable = lib.mkEnableOption "Invidious";
+      # Automatically initializes the database if necessary
+      check_tables = true;
+    };
 
-    settings =
-      let jsonType = with lib.types; nullOr (oneOf
-        [ bool str int (listOf jsonType) (attrsOf jsonType) ] ) // {
-          description = "JSON (null, bool, string, int, list of JSON or attrs of JSON)";
-        };
-      in lib.mkOption {
-        type = jsonType;
-        default = {};
-        description = ''
-          Invidious settings, see <xlink href="https://github.com/omarroth/invidious/wiki/Configuration"/>.
+    systemd.services.invidious = {
+      description = "Invidious (An alternative YouTube front-end)";
+      wants = [ "network-online.target" ];
+      after = [ "syslog.target" "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      # https://github.com/crystal-lang/crystal/issues/8126
+      # TODO: Can I remove this?
+      environment.HOME = "/var/empty";
+
+      serviceConfig = {
+        RestartSec = "2s";
+        DynamicUser = true;
+        ExecStart = "${pkgs.invidious}/bin/invidious";
+        WorkingDirectory = pkgs.runCommandNoCC "invidious-working-dir" {
+          config = builtins.toJSON cfg.settings;
+          passAsFile = "config";
+        } ''
+          mkdir -p $out/config
+
+          # Invidious reads the configuration from this path
+          mv "$configPath" $out/config/config.yml
+
+          # Needed for check_tables to be able to initialize the database
+          ln -s ${pkgs.invidious}/share/invidious/config/sql $out/config
         '';
       };
-
-    # TODO: Only export a `port` option? Different web servers?
-    nginx = lib.mkEnableOption "nginx";
+    };
 
   };
 
-  config = lib.mkIf cfg.enable {
+  # Settings necessary for running with an automatically managed local database
+  localDatabaseConfig = let
+    databaseUser = "kemal";
+    databaseName = "invidious";
+  in {
 
-    services.invidious.settings = {
-      channel_threads = lib.mkDefault 1;
-      feed_threads = lib.mkDefault 1;
-      full_refresh = lib.mkDefault false;
+    # While Invidious does support using a different non-local database, the
+    # migration scripts are hardcoded to this. So to get this working you'd have
+    # to run the (potentially adjusted) migration scripts manually on the other
+    # host, and that in sync with the Invidious update on this host, which would
+    # be a hassle. So for simplicity and better user experience, this module
+    # always uses a local database which gets managed fully automatic.
+
+    services.invidious.settings.db = {
+      user = databaseUser;
+      dbname = databaseName;
+      port = config.services.postgresql.port;
+      # Blank for unix sockets, see https://github.com/will/crystal-pg/blob/1548bb2552104241a8b020869f1a64c9744cfe44/src/pq/conninfo.cr#L100-L108
+      host = "";
+      # Not needed because peer authentication is enabled
+      password = "";
+    };
 
-      db = {
-        user = databaseUser;
-        dbname = databaseName;
-        port = config.services.postgresql.port;
-        host = ""; # Blank for unix sockets if possible, see https://github.com/will/crystal-pg/blob/1548bb2552104241a8b020869f1a64c9744cfe44/src/pq/conninfo.cr#L100-L108
-        password = ""; # Not needed because peer authentication is enabled
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ databaseName ];
+      ensureUsers = [{
+        name = databaseUser;
+        ensurePermissions = {
+          "DATABASE ${databaseName}" = "ALL PRIVILEGES";
+        };
+      }];
+      # This is only needed because the unix user invidious isn't the same as
+      # the database user. This tells postgres to map one to the other
+      identMap = ''
+        invidious invidious ${databaseUser}
+      '';
+      # And this specifically enables peer authentication for only this database
+      # , which allows passwordless authentication over the postgres unix socket
+      # for the user map given above
+      authentication = ''
+        local ${databaseName} ${databaseUser} peer map=invidious
+      '';
+    };
+
+    systemd.services.invidious-db-clean = {
+      description = "Invidious database cleanup";
+      documentation = [ "https://github.com/omarroth/invidious/wiki/Database-Information-and-Maintenance" ];
+      startAt = lib.mkDefault "weekly";
+      path = [ config.services.postgresql.package ];
+      script = ''
+        psql ${databaseName} ${databaseUser} -c "DELETE FROM nonces * WHERE expire < current_timestamp"
+        psql ${databaseName} ${databaseUser} -c "TRUNCATE TABLE videos"
+      '';
+      serviceConfig = {
+        DynamicUser = true;
+        # TODO: Does this work? Can systemd make this service run as the same user?
+        User = "invidious";
       };
     };
 
     systemd.services.invidious = {
-      description = "Invidious (An alternative YouTube front-end)";
-      after = [ "postgresql.service" "syslog.target" "network-online.target" ];
+      # TODO: Add description and docs
+      requires = [ "postgresql.service" ];
+      after = [ "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
 
       path = [ config.services.postgresql.package ];
 
+      # This script automatically migrates the database if necessary
       preStart = ''
+        set -x
         configDir=${pkgs.invidious}/share/invidious/config
         pastcommitsFile=${pkgs.invidious}/nix-support/invidious/pastcommits
         versionFile=$STATE_DIRECTORY/database-version
+        currentVersion=$(tail -1 "$pastcommitsFile")
 
         if ! [ -f "$versionFile" ]; then
 
-          echo "Creating initial database tables"
-          for sqlFile in "$configDir"/sql/*; do
-            psql invidious kemal < "$sqlFile"
-          done
-
-          commit=$(tail -1 "$pastcommitsFile")
-          echo "Initialized database at commit $commit"
-          echo "$commit" > "$versionFile"
+          echo "$currentVersion" > "$versionFile"
+          echo "Initialized database version at commit $currentVersion"
 
         else
 
-          previous=$(cat "$versionFile")
-          current=$(tail -1 "$pastcommitsFile")
-
-          if [ "$previous" != "$current" ]; then
-            echo "Database is from version $previous while the current " \
-              "version is $current, running migration scripts if any"
-
-            commits=$(sed -e "0,/$previous/d" "$pastcommitsFile")
-            for commit in $commits; do
-              migrationScript=$configDir/migrate-scripts/migrate-db-$commit.sh
-              if [ -f "$migrationScript" ]; then
-                echo "Running migration script $migrationScript"
-                "$migrationScript"
-              fi
-              echo "$commit" > "$versionFile"
-            done
-            echo "Finished running all migration scripts"
+          previousVersion=$(cat "$versionFile")
+
+          if [ "$previousVersion" = "$currentVersion" ]; then
+
+            echo "Database up-to-date, no automatic migration necessary"
+
+          else
+
+            echo "Database is from version $previousVersion while the current " \
+              "version is $currentVersion"
+
+            # This means either we're running a newer version in which case we
+            # should run the migration scripts, or an older version in which
+            # case this might not be able to handle the newer database so we
+            # should warn for that
+
+            # Finds all commits that happened between the $previousVersion and
+            # the $currentVersion
+            commits=$(sed -e "0,/$previousVersion/d" "$pastcommitsFile")
+
+            # If we couldn't find any commits, this means we're running a
+            # version older than the database
+            if [ -z "$commits" ]; then
+              echo "Database version is newer than the Invidious version " \
+                ", problems may occur because of this."
+            else
+              for commit in $commits; do
+                migrationScript=$configDir/migrate-scripts/migrate-db-$commit.sh
+                if [ -f "$migrationScript" ]; then
+                  echo "Running migration script $migrationScript"
+                  "$migrationScript"
+                fi
+                echo "$commit" > "$versionFile"
+              done
+              echo "Finished running all migration scripts"
+            fi
           fi
         fi
       '';
 
-      # https://github.com/crystal-lang/crystal/issues/8126
-      environment.HOME = "/var/empty";
-
       serviceConfig = {
-        RestartSec = "2s";
         User = "invidious";
-        Group = "invidious";
-        DynamicUser = true;
-        # Used for storing database version
+        # Only used for storing database version
         StateDirectory = "invidious";
-        ExecStart = "${pkgs.invidious}/bin/invidious";
-        WorkingDirectory = workingDir;
       };
-
     };
+  };
 
-    services.postgresql = {
-      enable = true;
-      ensureDatabases = [ databaseName ];
-      ensureUsers = [{
-        name = databaseUser;
-        ensurePermissions = {
-          "DATABASE ${databaseName}" = "ALL PRIVILEGES";
-        };
-      }];
-      authentication = ''
-        local ${databaseName} ${databaseUser} peer map=invidious
-      '';
-      identMap = ''
-        invidious invidious ${databaseUser}
-      '';
+  nginxConfig = lib.mkIf cfg.nginx {
+
+    services.invidious.settings = {
+      https_only = config.services.nginx.virtualHosts.${cfg.settings.domain}.forceSSL;
+
+      /*
+      TODO: What does this do?
+      hsts:              {type: Bool?, default: true}, # Enables 'Strict-Transport-Security'. Ensure that `domain` and all subdomains are served securely
+
+      Turn on forceSSL if hsts is enabled? Can hsts = true and forceSSL = false work? Not sure
+      If it can work, don't do that
+      If it can't, then do this or turn on hsts if forceSSL is enabled?
+      */
     };
 
-    services.nginx = lib.mkIf cfg.nginx {
+    systemd.services.invidious.after = [ "nginx.service" ];
+
+    services.nginx = {
       enable = true;
       virtualHosts.${cfg.settings.domain} = {
-        # TODO: Should this be the other way around? set https_only if nginx enabled and forceSSL true?
-        forceSSL = lib.mkIf (cfg.settings ? https_only) cfg.settings.https_only;
-        locations."/".proxyPass = "http://localhost:${port}";
+        locations."/".proxyPass = "http://localhost:${cfg.port}";
+        # TODO: Do we need to set root for this to work?
+        enableACME = lib.mkDefault true;
+        forceSSL = lib.mkDefault true;
       };
-
     };
 
     assertions = [{
-      assertion = cfg.nginx -> cfg.settings ? domain;
+      assertion = cfg.settings ? domain;
       message = "To use services.invidious.nginx, you need to set services.invidious.settings.domain";
     }];
+  };
 
+in {
+
+  options.services.invidious = {
+    enable = lib.mkEnableOption "Invidious";
+
+    settings =
+      let jsonType = with lib.types; nullOr (oneOf
+        [ bool str int (listOf jsonType) (attrsOf jsonType) ] ) // {
+          description = "JSON (null, bool, string, int, list of JSON or attrs of JSON)";
+        };
+      in lib.mkOption {
+        type = jsonType;
+        default = {};
+        description = ''
+          Invidious settings, see <xlink href="https://github.com/omarroth/invidious/wiki/Configuration"/>.
+        '';
+      };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      # Default from https://github.com/kemalcr/kemal/blob/15022c25b824ecbfe465862bfa8a8e37a4b6ab40/src/kemal/config.cr#L31
+      default = 3000;
+      description = ''
+        Port Invidious should listen on. To allow access from outside, you can
+        use either <option>services.invidious.nginx</option> or add <literal>
+        config.services.invidious.port</literal> to <option>
+        networking.firewall.allowedTCPPorts</option>.
+      '';
+    };
+
+    nginx = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Integrate Invidious with nginx by defining a proxy pass to it from the
+        domain specified in <option>services.invidious.settings.domain</option>,
+        enabling ACME integration and forcing SSL. Further configuration can be
+        done through <option>
+        services.nginx.virtualHosts.''${config.services.invidious.settings.domain}.*
+        </option>.
+      '';
+    };
   };
 
+  config = lib.mkIf cfg.enable (lib.mkMerge [
+    serviceConfig
+    localDatabaseConfig
+    nginxConfig
+  ]);
 }
