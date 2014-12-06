From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] WIP: Create service abstraction layer
Date: Sat, 06 Dec 2014 17:48:04 +0000
Message-ID: <5246.patch.539e58b40438@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/539e58b40438559041f9ac38141175bb1afe7df1
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix                                 |   3 +
 nixos/modules/module-list.nix                 |   5 +-
 nixos/modules/services/databases/mongodb.nix  | 134 ------
 .../modules/services/databases/postgresql.nix | 246 -----------
 .../system/activation/activation-script.nix   |   7 -
 nixos/modules/system/boot/sal.nix             | 103 +++++
 nixos/modules/system/boot/stage-2.nix         |   7 +
 nixos/tests/sal.nix                           |  19 +
 services/assertions.nix                       |  59 +++
 services/databases/mongodb.nix                | 133 ++++++
 services/databases/postgresql.nix             | 248 +++++++++++
 services/module-list.nix                      |   5 +
 services/process-managers/docker/fig.nix      |  79 ++++
 .../process-managers/docker/module-list.nix   |  21 +
 services/process-managers/docker/module.nix   | 364 ++++++++++++++++
 services/process-managers/docker/test.nix     |   8 +
 .../process-managers/supervisor/default.nix   |  68 +++
 .../process-managers/supervisor/module.nix    | 344 +++++++++++++++
 services/process-managers/supervisor/test.nix |   8 +
 services/service-config.nix                   | 412 ++++++++++++++++++
 services/services.nix                         | 186 ++++++++
 21 files changed, 2069 insertions(+), 390 deletions(-)
 delete mode 100644 nixos/modules/services/databases/mongodb.nix
 delete mode 100644 nixos/modules/services/databases/postgresql.nix
 create mode 100644 nixos/modules/system/boot/sal.nix
 create mode 100644 nixos/tests/sal.nix
 create mode 100644 services/assertions.nix
 create mode 100644 services/databases/mongodb.nix
 create mode 100644 services/databases/postgresql.nix
 create mode 100644 services/module-list.nix
 create mode 100644 services/process-managers/docker/fig.nix
 create mode 100644 services/process-managers/docker/module-list.nix
 create mode 100644 services/process-managers/docker/module.nix
 create mode 100644 services/process-managers/docker/test.nix
 create mode 100644 services/process-managers/supervisor/default.nix
 create mode 100644 services/process-managers/supervisor/module.nix
 create mode 100644 services/process-managers/supervisor/test.nix
 create mode 100644 services/service-config.nix
 create mode 100644 services/services.nix

diff --git a/lib/lists.nix b/lib/lists.nix
index d57c4893daa8..27d90e2cde1d 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -233,4 +233,7 @@ rec {
         xs = unique (drop 1 list);
       in [x] ++ remove x xs;
 
+  # Checks whether list contains element
+  contains = el: any (e: e == el);
+
 }
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e94cfeaf8d3b..78f196603ceb 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -113,12 +113,10 @@
   ./services/databases/influxdb.nix
   ./services/databases/memcached.nix
   ./services/databases/monetdb.nix
-  ./services/databases/mongodb.nix
   ./services/databases/mysql.nix
   ./services/databases/neo4j.nix
   ./services/databases/openldap.nix
   ./services/databases/opentsdb.nix
-  ./services/databases/postgresql.nix
   ./services/databases/redis.nix
   ./services/databases/virtuoso.nix
   ./services/desktops/accountsservice.nix
@@ -365,6 +363,7 @@
   ./system/boot/loader/raspberrypi/raspberrypi.nix
   ./system/boot/luksroot.nix
   ./system/boot/modprobe.nix
+  ./system/boot/sal.nix
   ./system/boot/shutdown.nix
   ./system/boot/stage-1.nix
   ./system/boot/stage-2.nix
@@ -407,4 +406,4 @@
   ./virtualisation/parallels-guest.nix
   ./virtualisation/virtualbox-guest.nix
   #./virtualisation/xen-dom0.nix
-]
+] ++ (import ../../services/module-list.nix)
diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
deleted file mode 100644
index 02e44ad88704..000000000000
--- a/nixos/modules/services/databases/mongodb.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  b2s = x: if x then "true" else "false";
-
-  cfg = config.services.mongodb;
-
-  mongodb = cfg.package;
-
-  mongoCnf = pkgs.writeText "mongodb.conf"
-  ''
-    bind_ip = ${cfg.bind_ip}
-    ${optionalString cfg.quiet "quiet = true"}
-    dbpath = ${cfg.dbpath}
-    syslog = true
-    fork = true
-    pidfilepath = ${cfg.pidFile}
-    ${optionalString (cfg.replSetName != "") "replSet = ${cfg.replSetName}"}
-    ${cfg.extraConfig}
-  '';
-
-in
-
-{
-
-  ###### interface
-
-  options = {
-
-    services.mongodb = {
-
-      enable = mkOption {
-        default = false;
-        description = "
-          Whether to enable the MongoDB server.
-        ";
-      };
-
-      package = mkOption {
-        default = pkgs.mongodb;
-        type = types.package;
-        description = "
-          Which MongoDB derivation to use.
-        ";
-      };
-
-      user = mkOption {
-        default = "mongodb";
-        description = "User account under which MongoDB runs";
-      };
-
-      bind_ip = mkOption {
-        default = "127.0.0.1";
-        description = "IP to bind to";
-      };
-
-      quiet = mkOption {
-        default = false;
-        description = "quieter output";
-      };
-
-      dbpath = mkOption {
-        default = "/var/db/mongodb";
-        description = "Location where MongoDB stores its files";
-      };
-
-      pidFile = mkOption {
-        default = "/var/run/mongodb.pid";
-        description = "Location of MongoDB pid file";
-      };
-
-      replSetName = mkOption {
-        default = "";
-        description = ''
-          If this instance is part of a replica set, set its name here.
-          Otherwise, leave empty to run as single node.
-        '';
-      };
-
-      extraConfig = mkOption {
-        default = "";
-        example = ''
-          nojournal = true
-        '';
-        description = "MongoDB extra configuration";
-      };
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = mkIf config.services.mongodb.enable {
-
-    users.extraUsers.mongodb = mkIf (cfg.user == "mongodb")
-      { name = "mongodb";
-        uid = config.ids.uids.mongodb;
-        description = "MongoDB server user";
-      };
-
-    environment.systemPackages = [ mongodb ];
-
-    systemd.services.mongodb =
-      { description = "MongoDB server";
-
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-
-        serviceConfig = {
-          ExecStart = "${mongodb}/bin/mongod --quiet --config ${mongoCnf}";
-          User = cfg.user;
-          PIDFile = cfg.pidFile;
-          Type = "forking";
-          TimeoutStartSec=120; # intial creating of journal can take some time
-          PermissionsStartOnly = true;
-        };
-
-        preStart = ''
-          if ! test -e ${cfg.dbpath}; then
-              install -d -m0700 -o ${cfg.user} ${cfg.dbpath}
-          fi
-          if ! test -e ${cfg.pidFile}; then
-              install -D -o ${cfg.user} /dev/null ${cfg.pidFile}
-          fi
-        '';
-      };
-
-  };
-
-}
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
deleted file mode 100644
index de14c56f7971..000000000000
--- a/nixos/modules/services/databases/postgresql.nix
+++ /dev/null
@@ -1,246 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.services.postgresql;
-
-  # see description of extraPlugins
-  postgresqlAndPlugins = pg:
-    if cfg.extraPlugins == [] then pg
-    else pkgs.buildEnv {
-      name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
-      paths = [ pg ] ++ cfg.extraPlugins;
-      postBuild =
-        ''
-          mkdir -p $out/bin
-          rm $out/bin/{pg_config,postgres,pg_ctl}
-          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}
-        '';
-    };
-
-  postgresql = postgresqlAndPlugins cfg.package;
-
-  flags = optional cfg.enableTCPIP "-i";
-
-  # The main PostgreSQL configuration file.
-  configFile = pkgs.writeText "postgresql.conf"
-    ''
-      hba_file = '${pkgs.writeText "pg_hba.conf" cfg.authentication}'
-      ident_file = '${pkgs.writeText "pg_ident.conf" cfg.identMap}'
-      log_destination = 'stderr'
-      port = ${toString cfg.port}
-      ${cfg.extraConfig}
-    '';
-
-  pre84 = versionOlder (builtins.parseDrvName postgresql.name).version "8.4";
-
-in
-
-{
-
-  ###### interface
-
-  options = {
-
-    services.postgresql = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to run PostgreSQL.
-        '';
-      };
-
-      package = mkOption {
-        type = types.package;
-        example = literalExample "pkgs.postgresql92";
-        description = ''
-          PostgreSQL package to use.
-        '';
-      };
-
-      port = mkOption {
-        type = types.int;
-        default = 5432;
-        description = ''
-          The port on which PostgreSQL listens.
-        '';
-      };
-
-      dataDir = mkOption {
-        type = types.path;
-        default = "/var/db/postgresql";
-        description = ''
-          Data directory for PostgreSQL.
-        '';
-      };
-
-      authentication = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Defines how users authenticate themselves to the server. By
-          default, "trust" access to local users will always be granted
-          along with any other custom options. If you do not want this,
-          set this option using "lib.mkForce" to override this
-          behaviour.
-        '';
-      };
-
-      identMap = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Defines the mapping from system users to database users.
-        '';
-      };
-
-      initialScript = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          A file containing SQL statements to execute on first startup.
-        '';
-      };
-
-      enableTCPIP = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether PostgreSQL should listen on all network interfaces.
-          If disabled, the database can only be accessed via its Unix
-          domain socket or via TCP connections to localhost.
-        '';
-      };
-
-      extraPlugins = mkOption {
-        type = types.listOf types.path;
-        default = [];
-        example = literalExample "pkgs.postgis";
-        description = ''
-          When this list contains elements a new store path is created.
-          PostgreSQL and the elments are symlinked into it. Then pg_config,
-          postgres and pc_ctl are copied to make them use the new
-          $out/lib directory as pkglibdir. This makes it possible to use postgis
-          without patching the .sql files which reference $libdir/postgis-1.5.
-        '';
-        # Note: the duplication of executables is about 4MB size.
-        # So a nicer solution was patching postgresql to allow setting the
-        # libdir explicitely.
-      };
-
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = "Additional text to be appended to <filename>postgresql.conf</filename>.";
-      };
-
-      recoveryConfig = mkOption {
-        type = types.nullOr types.lines;
-        default = null;
-        description = ''
-          Contents of the <filename>recovery.conf</filename> file.
-        '';
-      };
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = mkIf config.services.postgresql.enable {
-
-    services.postgresql.authentication =
-      ''
-        # Generated file; do not edit!
-        local all all              ident ${optionalString pre84 "sameuser"}
-        host  all all 127.0.0.1/32 md5
-        host  all all ::1/128      md5
-      '';
-
-    users.extraUsers.postgres =
-      { name = "postgres";
-        uid = config.ids.uids.postgres;
-        group = "postgres";
-        description = "PostgreSQL server user";
-      };
-
-    users.extraGroups.postgres.gid = config.ids.gids.postgres;
-
-    environment.systemPackages = [postgresql];
-
-    systemd.services.postgresql =
-      { description = "PostgreSQL Server";
-
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-
-        environment.PGDATA = cfg.dataDir;
-
-        path = [ pkgs.su postgresql ];
-
-        preStart =
-          ''
-            # Initialise the database.
-            if ! test -e ${cfg.dataDir}; then
-                mkdir -m 0700 -p ${cfg.dataDir}
-                if [ "$(id -u)" = 0 ]; then
-                  chown -R postgres ${cfg.dataDir}
-                  su -s ${pkgs.stdenv.shell} postgres -c 'initdb -U root'
-                else
-                  # For non-root operation.
-                  initdb
-                fi
-                rm -f ${cfg.dataDir}/*.conf
-                touch "${cfg.dataDir}/.first_startup"
-            fi
-
-            ln -sfn "${configFile}" "${cfg.dataDir}/postgresql.conf"
-            ${optionalString (cfg.recoveryConfig != null) ''
-              ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
-                "${cfg.dataDir}/recovery.conf"
-            ''}
-          ''; # */
-
-        serviceConfig =
-          { ExecStart = "@${postgresql}/bin/postgres postgres ${toString flags}";
-            User = "postgres";
-            Group = "postgres";
-            PermissionsStartOnly = true;
-
-            # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
-            # http://www.postgresql.org/docs/current/static/server-shutdown.html
-            KillSignal = "SIGINT";
-            KillMode = "mixed";
-
-            # Give Postgres a decent amount of time to clean up after
-            # receiving systemd's SIGINT.
-            TimeoutSec = 120;
-          };
-
-        # Wait for PostgreSQL to be ready to accept connections.
-        postStart =
-          ''
-            while ! psql --port=${toString cfg.port} postgres -c "" 2> /dev/null; do
-                if ! kill -0 "$MAINPID"; then exit 1; fi
-                sleep 0.1
-            done
-
-            if test -e "${cfg.dataDir}/.first_startup"; then
-              ${optionalString (cfg.initialScript != null) ''
-                cat "${cfg.initialScript}" | psql --port=${toString cfg.port} postgres
-              ''}
-              rm -f "${cfg.dataDir}/.first_startup"
-            fi
-          '';
-
-        unitConfig.RequiresMountsFor = "${cfg.dataDir}";
-      };
-
-  };
-
-}
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 2e5a70b3aa54..c602c492bb42 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -139,13 +139,6 @@ in
         mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
       '';
 
-    system.activationScripts.tmpfs =
-      ''
-        ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.devSize}" none /dev
-        ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.devShmSize}" none /dev/shm
-        ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.runSize}" none /run
-      '';
-
   };
 
 }
diff --git a/nixos/modules/system/boot/sal.nix b/nixos/modules/system/boot/sal.nix
new file mode 100644
index 000000000000..bc06af45733a
--- /dev/null
+++ b/nixos/modules/system/boot/sal.nix
@@ -0,0 +1,103 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.sal;
+
+in {
+  sal.systemName = "nixos";
+  sal.processManager.name = "systemd";
+  sal.processManager.supports = {
+    platforms = pkgs.systemd.meta.platforms;
+    fork = true;
+    syslog = true;
+    users = true;
+    privileged = true;
+    socketTypes = ["inet" "inet6" "unix"];
+    networkNamespaces = false;
+  };
+  sal.processManager.envNames = {
+    mainPid = "MAINPID";
+  };
+
+  systemd.services = mapAttrs (n: s:
+    let
+      mkScript = cmd:
+        if cmd != null then
+          let c = if cmd.script != null then cmd.script else cmd.command;
+          in if !cmd.privileged && s.user != "" && c != "" then ''
+            su -s ${pkgs.stdenv.shell} ${s.user} <<'EOF'
+            ${c}
+            EOF
+          '' else c
+        else "";
+
+    in mkMerge [
+      {
+        inherit (s) environment description path;
+
+        wantedBy = [ "multi-user.target" ];
+        after = mkMerge [
+          (map (n: "${n}.socket") s.requires.sockets)
+          (map (n: "${n}.service") s.requires.services)
+          (mkIf s.requires.networking ["network.target"])
+          (mkIf s.requires.displayManager ["display-manager.service"])
+        ];
+        requires = config.systemd.services.${n}.after;
+        script = mkIf (s.start.script != null) s.start.script;
+        preStart = mkIf (s.preStart != null) (mkScript s.preStart);
+        postStart = mkIf (s.postStart != null) (mkScript s.postStart);
+        preStop = mkIf (s.stop != null) (mkScript s.stop);
+        reload = mkIf (s.reload != null) (mkScript s.reload);
+        postStop = mkIf (s.postStop != null) (mkScript s.postStop);
+        serviceConfig = {
+          PIDFile = s.pidFile;
+          Type = s.type;
+          KillSignal = "SIG" + (toUpper s.stop.stopSignal);
+          KillMode = s.stop.stopMode;
+          PermissionsStartOnly = true;
+          StartTimeout = s.start.timeout;
+          StopTimeout = s.stop.timeout;
+          User = s.user;
+          Group = s.group;
+          WorkingDirectory = s.workingDirectory;
+        };
+      }
+      (mkIf (s.start.command != "") {
+        serviceConfig.ExecStart =
+          if s.start.processName != "" then
+            let cmd = head (splitString " " s.start.command);
+            in "@${cmd}${s.start.processName}${removePrefix cmd s.start.command}"
+          else s.start.command;
+      })
+      (mkIf (s.requires.dataContainers != []) {
+        preStart = mkBefore (
+          concatStrings (map (n:
+          let
+            dc = getAttr n config.sal.dataContainers;
+            path = "/var/${dc.type}/${if dc.name != "" then dc.name else n}";
+
+          in ''
+            mkdir -m ${dc.mode} -p ${path}
+            ${optionalString (dc.user != "") "chown -R ${dc.user} ${path}"}
+            ${optionalString (dc.group != "") "chgrp -R ${dc.group} ${path}"}
+          ''
+          ) s.requires.dataContainers)
+        );
+      })
+      (attrByPath ["systemd"] {} s.extra)
+    ]
+  ) config.sal.services;
+
+  systemd.sockets = mapAttrs (n: s: {
+    inherit (s) description;
+
+    listenStreams = [ s.listen ];
+  }) config.sal.sockets;
+
+  sal.dataContainerPaths = mapAttrs (n: dc:
+    "/var/${dc.type}/${if dc.name != "" then dc.name else n}"
+  ) config.sal.dataContainers;
+
+}
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 6155bb37cc52..e891a427d6fb 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -87,6 +87,13 @@ in
 
   config = {
 
+    system.activationScripts.tmpfs =
+      ''
+        ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.devSize}" none /dev
+        ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.devShmSize}" none /dev/shm
+        ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.runSize}" none /run
+      '';
+
     system.build.bootStage2 = bootStage2;
 
   };
diff --git a/nixos/tests/sal.nix b/nixos/tests/sal.nix
new file mode 100644
index 000000000000..ffa3cc8a5303
--- /dev/null
+++ b/nixos/tests/sal.nix
@@ -0,0 +1,19 @@
+import ./make-test.nix {
+  name = "sal";
+
+  machine = { config, pkgs, ... }: {
+    services.postgresql.enable = true;
+    services.postgresql.package = pkgs.postgresql92;
+    services.mongodb.enable = true;
+    services.mongodb.extraConfig = ''
+      nojournal = true
+    '';
+  };
+
+  testScript =
+    ''
+      startAll;
+      $machine->waitForUnit("mongodb.service");
+      $machine->shutdown;
+    '';
+}
diff --git a/services/assertions.nix b/services/assertions.nix
new file mode 100644
index 000000000000..838e2a430b87
--- /dev/null
+++ b/services/assertions.nix
@@ -0,0 +1,59 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+  assertionOptions = {
+    assertion = mkOption {
+      default = true;
+      description = "What to assert.";
+      type = types.bool;
+    };
+
+    message = mkOption {
+      default = "";
+      description = "Message to show on failed assertion.";
+      type = types.str;
+    };
+  };
+
+in {
+  options = {
+
+    assertions = mkOption {
+      type = types.listOf types.optionSet;
+      internal = true;
+      default = [];
+      options = [ assertionOptions ];
+      example = [ { assertion = false; message = "you can't enable this for that reason"; } ];
+      apply = assertions: {
+        outPath = assertions;
+        check = res: let
+          failed = map (x: x.message) (filter (x: !x.assertion) assertions);
+        in if [] == failed then res else
+          throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failed)}";
+      };
+      description = ''
+        This option allows modules to express conditions that must
+        hold for the evaluation of the system configuration to
+        succeed, along with associated error messages for the user.
+      '';
+    };
+
+    warnings = mkOption {
+      internal = true;
+      default = [];
+      type = types.listOf types.string;
+      example = [ "The `foo' service is deprecated and will go away soon!" ];
+      apply = warnings: {
+        outPath = warnings;
+        print = res: fold (w: x: builtins.trace "^[[1;31mwarning: ${w}^[[0m" x) res warnings;
+      };
+      description = ''
+        This option allows modules to show warnings to users during
+        the evaluation of the system configuration.
+      '';
+    };
+
+  };
+}
diff --git a/services/databases/mongodb.nix b/services/databases/mongodb.nix
new file mode 100644
index 000000000000..f5c066d8fc8d
--- /dev/null
+++ b/services/databases/mongodb.nix
@@ -0,0 +1,133 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  b2s = x: if x then "true" else "false";
+
+  pm = config.sal.processManager;
+  cfg = config.services.mongodb;
+  forking = pm.supports.fork && pm.supports.syslog;
+
+  mongodb = cfg.package;
+
+  mongoCnf = pkgs.writeText "mongodb.conf"
+  ''
+    bind_ip = ${cfg.bind_ip}
+    ${optionalString cfg.quiet "quiet = true"}
+    dbpath = ${cfg.dbpath}
+    syslog = ${b2s forking}
+    fork = ${b2s forking}
+    pidfilepath = ${cfg.pidFile}
+    ${optionalString (cfg.replSetName != "") "replSet = ${cfg.replSetName}"}
+    ${cfg.extraConfig}
+  '';
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.mongodb = {
+
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether to enable mongodb service.";
+      };
+
+      package = mkOption {
+        default = pkgs.mongodb;
+        type = types.package;
+        description = "
+          Which MongoDB derivation to use.
+        ";
+      };
+
+      bind_ip = mkOption {
+        default = "127.0.0.1";
+        description = "IP to bind to";
+      };
+
+      quiet = mkOption {
+        default = false;
+        description = "quieter output";
+      };
+
+      dbpath = mkOption {
+        default = config.sal.dataContainerPaths.mongodb;
+        description = "Location where MongoDB stores its files";
+      };
+
+      pidFile = mkOption {
+        default = "${config.sal.dataContainerPaths.mongodb-state}/mongodb.pid";
+        description = "Location of MongoDB pid file";
+      };
+
+      replSetName = mkOption {
+        default = "";
+        description = ''
+          If this instance is part of a replica set, set its name here.
+          Otherwise, leave empty to run as single node.
+        '';
+      };
+
+      extraConfig = mkOption {
+        default = "";
+        example = ''
+          nojournal = true
+        '';
+        description = "MongoDB extra configuration";
+      };
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf (cfg.enable) {
+    sal.services.mongodb = {
+      description = "MongoDB server";
+      platforms = pkgs.mongodb.meta.platforms;
+      type = "${if forking then "forking" else "simple"}";
+      start.command = "${mongodb}/bin/mongod --quiet --config ${mongoCnf}";
+
+      requires = {
+        networking = true;
+        dataContainers = ["mongodb" "mongodb-state"];
+      };
+
+      pidFile = cfg.pidFile;
+      user = "mongodb";
+    };
+
+    sal.dataContainers.mongodb = {
+      description = "Mongodb data container";
+      type = "db";
+      mode = "700";
+      user = "mongodb";
+    };
+
+    sal.dataContainers.mongodb-state = {
+      description = "Mongodb state container";
+      name = "mongodb";
+      type = "run";
+      mode = "755";
+      user = "mongodb";
+    };
+
+    environment.systemPackages = [ mongodb ];
+
+    users.extraUsers.mongodb = {
+      name = "mongodb";
+      uid = config.ids.uids.mongodb;
+      description = "MongoDB server user";
+    };
+  };
+
+}
diff --git a/services/databases/postgresql.nix b/services/databases/postgresql.nix
new file mode 100644
index 000000000000..a8291649afcc
--- /dev/null
+++ b/services/databases/postgresql.nix
@@ -0,0 +1,248 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.postgresql;
+  pm = config.sal.processManager;
+
+  # see description of extraPlugins
+  postgresqlAndPlugins = pg:
+    if cfg.extraPlugins == [] then pg
+    else pkgs.buildEnv {
+      name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
+      paths = [ pg ] ++ cfg.extraPlugins;
+      postBuild =
+        ''
+          mkdir -p $out/bin
+          rm $out/bin/{pg_config,postgres,pg_ctl}
+          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}
+        '';
+    };
+
+  postgresql = postgresqlAndPlugins cfg.package;
+
+  flags = optional cfg.enableTCPIP "-i";
+
+  # The main PostgreSQL configuration file.
+  configFile = pkgs.writeText "postgresql.conf"
+    ''
+      hba_file = '${pkgs.writeText "pg_hba.conf" cfg.authentication}'
+      ident_file = '${pkgs.writeText "pg_ident.conf" cfg.identMap}'
+      log_destination = 'stderr'
+      port = ${toString cfg.port}
+      ${cfg.extraConfig}
+    '';
+
+  pre84 = versionOlder (builtins.parseDrvName postgresql.name).version "8.4";
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.postgresql = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to run PostgreSQL.
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        example = literalExample "pkgs.postgresql92";
+        description = ''
+          PostgreSQL package to use.
+        '';
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 5432;
+        description = ''
+          The port on which PostgreSQL listens.
+        '';
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = config.sal.dataContainerPaths.postgresql;
+        description = ''
+          Data directory for PostgreSQL.
+        '';
+      };
+
+      authentication = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Defines how users authenticate themselves to the server. By
+          default, "trust" access to local users will always be granted
+          along with any other custom options. If you do not want this,
+          set this option using "lib.mkForce" to override this
+          behaviour.
+        '';
+      };
+
+      identMap = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Defines the mapping from system users to database users.
+        '';
+      };
+
+      initialScript = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          A file containing SQL statements to execute on first startup.
+        '';
+      };
+
+      enableTCPIP = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether PostgreSQL should listen on all network interfaces.
+          If disabled, the database can only be accessed via its Unix
+          domain socket or via TCP connections to localhost.
+        '';
+      };
+
+      extraPlugins = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        example = literalExample "pkgs.postgis";
+        description = ''
+          When this list contains elements a new store path is created.
+          PostgreSQL and the elments are symlinked into it. Then pg_config,
+          postgres and pc_ctl are copied to make them use the new
+          $out/lib directory as pkglibdir. This makes it possible to use postgis
+          without patching the .sql files which reference $libdir/postgis-1.5.
+        '';
+        # Note: the duplication of executables is about 4MB size.
+        # So a nicer solution was patching postgresql to allow setting the
+        # libdir explicitely.
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Additional text to be appended to <filename>postgresql.conf</filename>.";
+      };
+
+      recoveryConfig = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = ''
+          Contents of the <filename>recovery.conf</filename> file.
+        '';
+      };
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.postgresql.enable {
+
+    services.postgresql.authentication =
+      ''
+        # Generated file; do not edit!
+        local all all              ident ${optionalString pre84 "sameuser"}
+        host  all all 127.0.0.1/32 md5
+        host  all all ::1/128      md5
+      '';
+
+    environment.systemPackages = [ postgresql ];
+
+    sal.services.postgresql =
+      { description = "PostgreSQL Server";
+
+        platforms = platforms.unix;
+        requires = {
+          networking = true;
+          dataContainers = [ "postgresql" ];
+          ports = [ cfg.port ];
+          dropPrivileges = pm.supports.privileged;
+        };
+
+        environment.PGDATA = cfg.dataDir;
+        path = [ postgresql ];
+        user = "postgres";
+        group = "postgres";
+
+        start.command = "${postgresql}/bin/postgres ${toString flags}";
+        start.processName = "postgres";
+        preStart.script =
+          ''
+            # Initialise the database.
+            if ! test -e ${cfg.dataDir}/.db-created; then
+              initdb ${optionalString (pm.supports.privileged) "-U root"}
+              rm -f ${cfg.dataDir}/*.conf
+              touch "${cfg.dataDir}"/{.db-created,.first-startup}
+            fi
+
+            ln -sfn "${configFile}" "${cfg.dataDir}/postgresql.conf"
+            ${optionalString (cfg.recoveryConfig != null) ''
+              ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
+                "${cfg.dataDir}/recovery.conf"
+            ''}
+          '';
+
+        # Wait for PostgreSQL to be ready to accept connections.
+        postStart.script =
+          ''
+            while ! psql --port=${toString cfg.port} "postgres" -c "" 2> /dev/null; do
+              if ! kill -0 "${"\$" + pm.envNames.mainPid}"; then exit 1; fi
+              sleep 0.1
+            done
+
+            if test -e "${cfg.dataDir}/.first-startup"; then
+              ${optionalString (cfg.initialScript != null) ''
+                cat "${cfg.initialScript}" | psql --port=${toString cfg.port} "postgres"
+              ''}
+              rm -f "${cfg.dataDir}/.first-startup"
+            fi
+          '';
+        postStart.privileged = pm.supports.privileged;
+
+        # Give Postgres a decent amount of time to clean up after
+        # receiving systemd's SIGINT.
+        stop.timeout = 120;
+
+        # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
+        # http://www.postgresql.org/docs/current/static/server-shutdown.html
+        stop.stopSignal = "INT";
+        stop.stopMode = "mixed";
+      };
+
+    sal.dataContainers.postgresql = {
+      description = "PostgreSQL data container";
+      type = "db";
+      mode = "0700";
+      user = "postgres";
+      group = "postgres";
+    };
+
+   users.extraUsers.postgres = {
+     name = "postgres";
+     uid = config.ids.uids.postgres;
+     group = "postgres";
+     description = "PostgreSQL server user";
+   };
+
+   users.extraGroups.postgres.gid = config.ids.gids.postgres;
+
+  };
+
+}
diff --git a/services/module-list.nix b/services/module-list.nix
new file mode 100644
index 000000000000..5e2d9a996a47
--- /dev/null
+++ b/services/module-list.nix
@@ -0,0 +1,5 @@
+[
+  ./services.nix
+  ./databases/mongodb.nix
+  ./databases/postgresql.nix
+]
diff --git a/services/process-managers/docker/fig.nix b/services/process-managers/docker/fig.nix
new file mode 100644
index 000000000000..fb2d9740d07b
--- /dev/null
+++ b/services/process-managers/docker/fig.nix
@@ -0,0 +1,79 @@
+{ pkgs ? import ./../../../default.nix {}, configuration }:
+
+with pkgs.lib;
+
+let
+  config = (evalModules {
+    modules = [configuration] ++ (import ./module-list.nix);
+    args = { inherit pkgs; };
+  }).config;
+
+  #dockerimage = pkgs.stdenv.mkDerivation {
+    #name = "docker-base-container";
+
+    #rootfs = import ../../../nixos/lib/make-system-tarball.nix {
+      #inherit (pkgs) stdenv perl xz pathsFromGraph;
+
+      #contents = [];
+      #extraArgs = "--owner=0";
+
+      #storeContents = (flatten (mapAttrsToList (name: instance:
+        #[{ object = instance.entrypoint;
+          #symlink = "none";
+        #}
+        #{ object = instance.entrypoint;
+          #symlink = "/init";
+        #}]
+      #) (config.sal.docker.containers))) ++ [
+        #{ object = pkgs.stdenv.shell;
+          #symlink = "/bin/bash";
+        #}
+      #];
+    #};
+
+    #dockerfile = pkgs.writeText "base-dockerfile" ''
+      #FROM scratch
+      #ADD rootfs.tar /
+    #'';
+
+    #buildCommand = ''
+      #mkdir -p $out && cd $out
+      #echo $rootfs
+      #xz -kcd $rootfs/tarball/*.tar.xz > rootfs.tar
+      #cp $dockerfile Dockerfile
+    #'';
+  #};
+
+  #mkDockerfile = config: pkgs.writeText "docker-${config.name}-dockerfile" ''
+    #FROM scratch
+    #${optionalString (config.expose != [])
+      #"EXPOSE ${concatMapStringsSep " " (port: toString port) config.expose}"
+    #}
+    #${concatStringsSep "\n" (map (volume:
+      #"VOLUME ${volume.volumePath}"
+    #) config.volumes)}
+    #ENTRYPOINT ["${config.entrypoint}"]
+  #'';
+
+  instance = container: ''
+    ${container.name}:
+      image: scratch
+      ${optionalString (container.links!=[]) ''links:
+        ${concatMapStringsSep "\n" (c: "- ${c}") container.links}''}
+      ${optionalString (container.ports!=[]) ''ports:
+        ${concatMapStringsSep "\n" (c: ''- "${toString p.containerPort}:${toString p.bindPort}'') container.ports}''}
+      entrypoint: ${container.entrypoint}
+      volumes:
+        - /nix/store:/nix/store
+  '';
+
+in pkgs.stdenv.mkDerivation {
+  name = "docker-image";
+
+  buildCommand = config.assertions.check config.warnings.print ''
+    cp ${pkgs.writeText "docker-yml"
+    (concatStrings (mapAttrsToList (name: container:
+      "${instance container}"
+    ) config.sal.docker.containers))} $out
+  '';
+}
diff --git a/services/process-managers/docker/module-list.nix b/services/process-managers/docker/module-list.nix
new file mode 100644
index 000000000000..575acbc4f3f9
--- /dev/null
+++ b/services/process-managers/docker/module-list.nix
@@ -0,0 +1,21 @@
+[
+  ./module.nix
+  ../../assertions.nix
+  ../../../nixos/modules/misc/ids.nix
+  ../../../nixos/modules/config/users-groups.nix
+  ../../../nixos/modules/system/activation/activation-script.nix
+  ../../../nixos/modules/system/etc/etc.nix
+  ../../../nixos/modules/security/setuid-wrappers.nix
+  ../../../nixos/modules/security/pam.nix
+  ../../../nixos/modules/security/pam_usb.nix
+  ../../../nixos/modules/config/system-environment.nix
+  ../../../nixos/modules/config/nsswitch.nix
+  ../../../nixos/modules/config/timezone.nix
+  ../../../nixos/modules/programs/shadow.nix
+  ../../../nixos/modules/programs/bash/bash.nix
+  ../../../nixos/modules/programs/environment.nix
+  ../../../nixos/modules/config/system-path.nix
+  ../../../nixos/modules/config/shells-environment.nix
+  ../../../nixos/modules/services/misc/nix-daemon.nix
+  ../../../nixos/modules/misc/version.nix
+] ++ (import ../../module-list.nix)
diff --git a/services/process-managers/docker/module.nix b/services/process-managers/docker/module.nix
new file mode 100644
index 000000000000..65815d80687a
--- /dev/null
+++ b/services/process-managers/docker/module.nix
@@ -0,0 +1,364 @@
+# Builds a bunch of docker instances
+
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.sal.docker;
+  pm = config.sal.processManager;
+
+  systemBuilder = ''
+    mkdir $out
+
+    echo "$activationScript" > $out/activate
+    substituteInPlace $out/activate --subst-var out
+    chmod u+x $out/activate
+    unset activationScript
+
+    ln -s ${config.system.build.etc}/etc $out/etc
+    ln -s ${config.system.path} $out/sw
+    echo -n "$nixosVersion" > $out/nixos-version
+    echo -n "$system" > $out/system
+  '';
+
+  # Putting it all together.  This builds a store path containing
+  # symlinks to the various parts of the built configuration (the
+  # kernel, systemd units, init scripts, etc.) as well as a script
+  # `switch-to-configuration' that activates the configuration and
+  # makes it bootable.
+  system = pkgs.stdenv.mkDerivation {
+      name = "nixos-${config.system.nixosVersion}";
+      preferLocalBuild = true;
+      buildCommand = systemBuilder;
+
+      inherit (pkgs) utillinux coreutils;
+
+      activationScript = config.system.activationScripts.script;
+      nixosVersion = config.system.nixosVersion;
+  } ;
+
+  dockerVolumeOptions = {
+    hostPath = mkOption {
+      description = "Docker volume path on a host.";
+      default = "";
+      type = types.str;
+    };
+
+    volumePath = mkOption {
+      description = "Docker volume path in container.";
+      type = types.str;
+    };
+
+    readOnly = mkOption {
+      description = "Docker volume flag indicating if volume is mounted as read only.";
+      type = types.bool;
+      default = false;
+    };
+  };
+
+  portOptions = {
+    containerPort = mkOption {
+      description = "Container port to .";
+      type = types.int;
+    };
+
+    bindPort = mkOption {
+      description = "Host port to bind to.";
+      type = types.int;
+    };
+
+    bindHost = mkOption {
+      description = "Hostname to bind to.";
+      type = types.str;
+    };
+  };
+
+  redirectOptions = { name, config, ... }: {
+    options = {
+      port = mkOption {
+        description = "Local listening port.";
+        type = types.int;
+      };
+
+      portEnv = mkOption {
+        description = "Environment variable name where port is written.";
+        example = "DB_PORT_5432_TCP_PORT";
+        type = types.str;
+      };
+
+      addressEnv = mkOption {
+        description = "Environment variable name where address is written.";
+        example = "DB_PORT_5432_TCP_ADDR";
+        type = types.str;
+      };
+    };
+
+    config = {
+      portEnv = mkDefault "${toUpper name}_${toString config.port}_TCP_PORT";
+      addressEnv = mkDefault "${toUpper name}_${toString config.port}_TCP_ADDR";
+    };
+  };
+
+  dockerContainerOptions = {
+    name = mkOption {
+      description = "Name of the docker container";
+      type = types.str;
+      default = "";
+    };
+
+    service = mkOption {
+      description = "Sal service for docker container.";
+    };
+
+    base = mkOption {
+      description = "Docker name of the base container to use.";
+      type = types.str;
+      default = sal.docker.name;
+    };
+
+    entrypoint = mkOption {
+      description = "Docker container entrypoint script.";
+      type = types.package;
+    };
+
+    startScript = mkOption {
+      description = "Docker container script, that starts process.";
+      type = types.lines;
+    };
+
+    environment = mkOption {
+      description = "Docker container exposed environment variables.";
+      default = {};
+      type = types.attrsOf types.str;
+    };
+
+    links = mkOption {
+      description = "Docker container list of container names to link with.";
+      type = types.listOf types.str;
+      default = [];
+    };
+
+    volumesFrom = mkOption {
+      description = "Docker container list of volumes from other containers.";
+      type = types.listOf types.str;
+      default = [];
+    };
+
+    volumes = mkOption {
+      description = "Docker container list of volumes to mount.";
+      type = types.listOf types.optionSet;
+      options = [ dockerVolumeOptions ];
+      default = [];
+    };
+
+    expose = mkOption {
+      description = "Docker container list of ports container exposes.";
+      type = types.listOf types.int;
+      default = [];
+    };
+
+    ports = mkOption {
+      description = "Docker container list of ports to bind from a container.";
+      type = types.listOf types.optionSet;
+      options = [ portOptions ];
+      default = [];
+    };
+
+    redirects = mkOption {
+      description = "List of port redirects for local ports.";
+      options = [ redirectOptions ];
+      type = types.attrsOf types.optionSet;
+      default = {};
+    };
+
+    workingDirectory = mkOption {
+      description = "Docker container working directory.";
+      type = types.nullOr types.path;
+      default = null;
+    };
+  };
+
+  dockerConfig = { name, config, ... }: {
+    config.entrypoint = let
+    in pkgs.writeScript "docker-${name}-entrypoint" ''
+      #!${pkgs.stdenv.shell} -e
+
+      ${concatStringsSep "\n" (mapAttrsToList (n: v:
+        "export ${n}='${v}'"
+      ) config.environment)}
+
+      mkdir -m 01777 -p /tmp
+      mkdir -m 0755 -p /var /var/log /var/lib /var/db
+      mkdir -m 0755 -p /nix/var
+      mkdir -m 0700 -p /root
+      mkdir -m 0755 -p /bin # for the /bin/sh symlink
+      mkdir -m 0755 -p /home
+      mkdir -m 0755 -p /run
+
+      # For backwards compatibility, symlink /var/run to /run, and /var/lock
+      # to /run/lock.
+      ln -s /run /var/run
+      ln -s /run/lock /var/lock
+
+      mkdir -p /var/setuid-wrappers
+
+      ${system}/activate
+
+      ${concatStringsSep "\n" (mapAttrsToList (n: v:
+        "${pkgs.socat}/bin/socat TCP-LISTEN:${toString v.port},fork TCP:\$${v.addressEnv}:\$${v.portEnv} &"
+      ) config.redirects)}
+
+      ${optionalString (config.workingDirectory != null)
+        "cd ${config.workingDirectory}"
+      }
+
+      ${config.startScript}
+    '';
+  };
+
+in {
+  options = {
+    system.build = mkOption {
+      internal = true;
+      default = {};
+      description = ''
+        Attribute set of derivations used to setup the system.
+      '';
+    };
+
+    users.ldap.enable = mkOption {
+      internal = true;
+      default = false;
+    };
+
+    services.samba.syncPasswordsByPam = mkOption {
+      internal = true;
+      default = false;
+    };
+
+    boot.isContainer = mkOption {
+      internal = true;
+      default = true;
+    };
+
+    services.avahi.nssmdns = mkOption {
+      internal = true;
+      default = false;
+    };
+
+    services.samba.nsswins = mkOption {
+      internal = true;
+      default = false;
+    };
+
+    krb5.enable = mkOption {
+      internal = true;
+      default = false;
+    };
+
+    systemd = mkSinkUndeclaredOption {};
+
+    sal.docker = {
+      containers = mkOption {
+        default = {};
+        type = types.attrsOf types.optionSet;
+        options = [ dockerContainerOptions dockerConfig ];
+        description = "List of docker exposed instances.";
+      };
+    };
+
+  };
+
+  config = {
+    sal.systemName = "docker";
+    sal.processManager.name = "docker";
+    sal.processManager.supports = {
+      platforms = [ "x86_64-linux" ];
+      users = true;
+      privileged = true;
+      networkNamespaces = true;
+    };
+    sal.processManager.envNames = {
+      mainPid = "MAINPID";
+    };
+
+    sal.docker.containers = mapAttrs (name: service: {
+      inherit service;
+      name = mkDefault service.name;
+      environment = service.environment // {
+        PATH = "${makeSearchPath "bin" service.path}:${makeSearchPath "sbin" service.path}";
+      };
+      links = mkDefault service.requires.services;
+      expose = mkDefault (map (p: p.number) service.requires.ports);
+      volumes = map (name: {
+        volumePath = mkDefault sal.dataContainerPaths."${name}";
+      }) service.requires.dataContainers;
+      workingDirectory = mkDefault service.workingDirectory;
+      startScript = let
+        mkScript = cmd:
+        let
+          command = if cmd == null then null else
+            if cmd.command != "" then cmd.command
+            else if cmd.script != null then cmd.script
+            else null;
+
+        in if command != null then ''
+          timeout ${toString cmd.timeout} ${if !cmd.privileged then "${pkgs.su}/bin/su -s ${pkgs.stdenv.shell} ${service.user}" else pkgs.stdenv.shell} <<'EOF'
+          ${command}
+          EOF
+        '' else "";
+
+      in ''
+        ${concatStringsSep "\n" (map (name:
+        let
+          dc = getAttr name config.sal.dataContainers;
+          path = getAttr name config.sal.dataContainerPaths;
+        in ''
+        mkdir -m ${dc.mode} -p ${path}
+        chown ${if dc.user == "" then "root" else dc.user} ${path}
+        chgrp ${if dc.group == "" then "root" else dc.user} ${path}
+        '') service.requires.dataContainers)}
+
+        # Run pre start scripts
+        ${mkScript service.preStart}
+
+        # Setup SIGTERM trap
+        _term() {
+          printf "%s\n" "Caught SIGTERM signal!"
+          ${if service.stop != null &&( service.stop.command == "" || service.stop.script == null) then
+            ''timeout ${toString service.stop.timeout} \
+              kill -${toString service.stop.stopSignal} ${pm.envNames.mainPid.var} 2>/dev/null''
+          else
+            mkScript service.stop
+          }
+        }
+
+        trap _term SIGTERM
+        trap _term SIGINT
+
+        # Execute program and save pid
+
+        ${if !service.start.privileged then
+          "${pkgs.su}/bin/su -s ${pkgs.stdenv.shell} ${service.user}" else pkgs.stdenv.shell} -c "${
+          if service.start.command!="" then service.start.command
+          else if isDerivation service.start.script then
+            service.start.script else
+            pkgs.writeText "${name}-start" ''
+              #!${pkgs.stdenv.shell}
+              ${service.start.script}
+            ''}" &
+        export ${pm.envNames.mainPid}=$!
+
+        # Run post start scripts
+        ${mkScript service.postStart}
+
+        wait
+      '';
+    }) config.sal.services;
+
+    sal.dataContainerPaths = mapAttrs (n: dc:
+      "/var/${dc.type}/${if dc.name != "" then dc.name else n}"
+    ) config.sal.dataContainers;
+  };
+}
diff --git a/services/process-managers/docker/test.nix b/services/process-managers/docker/test.nix
new file mode 100644
index 000000000000..ac8731e6ff42
--- /dev/null
+++ b/services/process-managers/docker/test.nix
@@ -0,0 +1,8 @@
+{ config, pkgs, ... }:
+
+{
+  services.postgresql.enable = true;
+  services.postgresql.package = pkgs.postgresql;
+  services.mongodb.enable = true;
+  sal.docker.containers.postgresql.redirects.mongodb.port = 10000;
+}
diff --git a/services/process-managers/supervisor/default.nix b/services/process-managers/supervisor/default.nix
new file mode 100644
index 000000000000..5110ea9cc761
--- /dev/null
+++ b/services/process-managers/supervisor/default.nix
@@ -0,0 +1,68 @@
+{ name, pkgs ? import ./../../../default.nix {}, configuration }:
+
+with pkgs.lib;
+
+let
+  supervisor = pkgs.pythonPackages.supervisor;
+
+  config = (evalModules {
+    modules = [
+      configuration ./module.nix ../../assertions.nix
+      {
+        sal.processManager.supports.privileged = false;
+        sal.supervisor.unprivilegedUser = "nobody";
+        sal.supervisor.stateDir = "/tmp/services";
+      }
+    ] ++ (import ../../module-list.nix);
+    args = { inherit pkgs; };
+  }).config;
+
+  supervisordWrapper = pkgs.writeScript "supervisord-wrapper" ''
+    #!${pkgs.stdenv.shell} -e
+    extraFlags=""
+    if [ -n "$STATEDIR" ]; then
+      extraFlags="-j $STATEDIR/run/supervisord.pid -d $STATEDIR -q $STATEDIR/log/ -l $STATEDIR/log/supervisord.log"
+      mkdir -p "$STATEDIR"/{run,log}
+    else
+      mkdir -p "${config.sal.supervisor.stateDir}"/{run,log}
+    fi
+
+    # Run supervisord
+    exec ${supervisor}/bin/supervisord -c "${config.sal.supervisor.config}" $extraFlags "$@"
+  '';
+
+  supervisorctlWrapper = pkgs.writeScript "supervisorctl-wrapper" ''
+    #!${pkgs.stdenv.shell}
+    exec ${supervisor}/bin/supervisorctl -c "${config.sal.supervisor.config}" "$@"
+  '';
+
+  stopServices = pkgs.writeScript "stopServices" ''
+    #!${pkgs.stdenv.shell}
+    ${supervisorctlWrapper} shutdown
+  '';
+
+  servicesControl  = pkgs.stdenv.mkDerivation {
+    name = "${name}-servicesControl";
+
+    phases = [ "installPhase" ];
+
+    installPhase = config.assertions.check (config.warnings.print ''
+      mkdir -p $out/bin/
+      ln -s ${supervisordWrapper} $out/bin/${name}-start-services
+      ln -s ${stopServices} $out/bin/${name}-stop-services
+      ln -s ${supervisorctlWrapper} $out/bin/${name}-control-services
+    '');
+  };
+
+  systemPackages = pkgs.runCommand "${name}-system-packages" {} ''
+    mkdir -p $out
+    ln -s ${pkgs.buildEnv {
+      name = "${name}-system-packages-env";
+      paths = config.environment.systemPackages;
+    }}/{bin,sbin} $out/
+  '';
+
+in pkgs.buildEnv {
+  name = "${name}-services";
+  paths = [ servicesControl systemPackages ];
+}
diff --git a/services/process-managers/supervisor/module.nix b/services/process-managers/supervisor/module.nix
new file mode 100644
index 000000000000..11605fc28260
--- /dev/null
+++ b/services/process-managers/supervisor/module.nix
@@ -0,0 +1,344 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+let
+  pm = config.sal.processManager;
+  cfg = config.sal.supervisor;
+
+  serviceOptions = { config, name, ... }: {
+    options = {
+      name = mkOption {
+        description = "Name of the service.";
+        type = types.str;
+      };
+
+      command = mkOption {
+        description = "Supervisor command to execute to start service.";
+        type = types.package;
+      };
+
+      processname = mkOption {
+        description = "Supervisor name of the process.";
+        default = "";
+        type = types.str;
+      };
+
+      pidfile = mkOption {
+        description = ''
+          Service pid file location.
+        '';
+        default = null;
+        type = types.nullOr types.path;
+      };
+
+      forking = mkOption {
+        description = ''
+          Whether service is forking itself.
+        '';
+        default = false;
+        type = types.bool;
+      };
+
+      directory = mkOption {
+        description = ''
+          A file path representing a directory to which supervisord should temporarily
+          chdir before exec’ing the child.
+        '';
+        default = null;
+        type = types.nullOr types.path;
+      };
+
+      environment = mkOption {
+        description = "Supervisor service environment variables.";
+        default = {};
+        type = types.attrsOf types.str;
+      };
+
+      stopsignal = mkOption {
+        description = ''
+          The signal used to kill the program when a stop is requested. This can be
+          any of TERM, HUP, INT, QUIT, KILL, USR1, or USR2.
+        '';
+        default = "TERM";
+        type = types.enum ["TERM" "HUP" "INT" "QUIT" "KILL" "USR1" "USR2"];
+      };
+
+      stopwaitsecs = mkOption {
+        description = ''
+          The number of seconds to wait for the OS to return a SIGCHILD to
+          supervisord after the program has been sent a stopsignal. If this number
+          of seconds elapses before supervisord receives a SIGCHILD from the process,
+          supervisord will attempt to kill it with a final SIGKILL.
+        '';
+        default = 3;
+        type = types.int;
+      };
+
+      stopasgroup = mkOption {
+        description = ''
+          If true, the flag causes supervisor to send the stop signal to the whole
+          process group and implies killasgroup is true. This is useful for programs,
+          such as Flask in debug mode, that do not propagate stop signals to their
+          children, leaving them orphaned.
+        '';
+        default = false;
+        type = types.bool;
+      };
+
+      killasgroup = mkOption {
+        description = ''
+          If true, when resorting to send SIGKILL to the program to terminate it
+          send it to its whole process group instead, taking care of its children
+          as well, useful e.g with Python programs using multiprocessing.
+        '';
+        default = false;
+        type = types.bool;
+      };
+
+      exitcodes = mkOption {
+        description = ''
+          The list of “expected” exit codes for this program. If the autorestart
+          parameter is set to unexpected, and the process exits in any other way
+          than as a result of a supervisor stop request, supervisord will restart
+          the process if it exits with an exit code that is not defined in this list.
+        '';
+        type = types.listOf types.int;
+      };
+
+      autostart = mkOption {
+        description = ''
+          If true, this program will start automatically when supervisord is
+          started.
+        '';
+        type = types.bool;
+        default = true;
+      };
+
+      autorestart = mkOption {
+        description = ''
+          May be one of false, unexpected, or true. If false, the process will
+          never be autorestarted. If unexpected, the process will be restart when
+          the program exits with an exit code that is not one of the exit codes
+          associated with this process’ configuration (see exitcodes). If true,
+          the process will be unconditionally restarted when it exits, without
+          regard to its exit code.
+        '';
+        default = "unexpected";
+      };
+
+      section = mkOption {
+        description = ''
+          Service configuration section in supervisor config.
+        '';
+        example = ''
+          [program:cat]
+          command=/bin/cat
+          process_name=%(program_name)s
+          numprocs=1
+          directory=/tmp
+          umask=022
+          priority=999
+          autostart=true
+          autorestart=true
+          startsecs=10
+          startretries=3
+          exitcodes=0,2
+          stopsignal=TERM
+          stopwaitsecs=10
+          user=chrism
+          redirect_stderr=false
+          environment=A="1",B="2"
+          serverurl=AUTO
+        '';
+        type = types.lines;
+        internal = true;
+      };
+    };
+
+    config = let
+      b2s = value: if value then "true" else "false";
+    in {
+      section = ''
+      [program:${config.name}]
+      command=${
+        if config.forking then
+          "${pkgs.pythonPackages.supervisor}/bin/pidproxy ${config.pidfile} ${config.command}"
+        else
+          config.command
+      }
+      process_name=${if config.processname!="" then config.processname else "%(program_name)s"}
+      ${optionalString (config.directory != null) "directory=${config.directory}"}
+      environment=${
+        concatStringsSep "," (mapAttrsToList (k: v: "${k}=\"${v}\"") config.environment)
+      }
+      autostart=${b2s config.autostart}
+      autorestart=${if isBool config.autorestart then b2s config.autorestart else config.autorestart}
+      stopwaitsecs=${toString config.stopwaitsecs}
+      stopsignal=${config.stopsignal}
+      stopasgroup=${b2s config.stopasgroup}
+      killasgroup=${b2s config.killasgroup}
+      exitcodes=${concatMapStringsSep "," toString config.exitcodes}
+      '';
+    };
+  };
+in {
+  options = {
+    sal.supervisor = {
+      services = mkOption {
+        description = "List of supervisord services.";
+        type = types.attrsOf types.optionSet;
+        options = [ serviceOptions ];
+      };
+
+      stateDir = mkOption {
+        description = "Service state directory.";
+        type = types.path;
+      };
+
+      port = mkOption {
+        description = "Supervisord listening port.";
+        type = types.int;
+        default = 65123;
+      };
+
+      unprivilegedUser = mkOption {
+        description = ''
+          Unprivileged user to run services with. This is required if supervisor
+          is running as root and service requires to drop privileges.
+        '';
+        type = types.str;
+        default = "nobody";
+      };
+
+      config = mkOption {
+        description = "Supervisord configuration.";
+        type = types.package;
+        internal = true;
+      };
+    };
+
+    environment.systemPackages = mkOption {};
+
+    users = mkSinkUndeclaredOptions {};
+  };
+
+  config = {
+    sal.systemName = "linux";
+    sal.processManager.name = "supervisor";
+    sal.processManager.supports = {
+      platforms = platforms.unix;
+      fork = true;
+
+      # Supervisor can drop privileges if it is privileged and has unprivileged
+      # user that it can drop to avalible
+      dropPrivileges =
+        pm.supports.privileged && sal.supervisor.unprivilegedUser != "";
+    };
+    sal.processManager.envNames = {
+      mainPid = "MAINPID";
+    };
+
+    sal.supervisor.services = mapAttrs (name: service: {
+      name = mkDefault service.name;
+      command =
+      let
+
+        runUnPrivileged = cmd:
+          !cmd.privileged &&
+          pm.supports.privileged &&
+          cfg.unprivilegedUser != "";
+
+        mkScript = cmd:
+        let
+          command = if cmd == null then null else
+            if cmd.command != "" then cmd.command
+            else if cmd.script != null then cmd.script
+            else null;
+
+        in if command != null then ''
+          timeout ${toString cmd.timeout} ${if runUnPrivileged cmd then "${pkgs.su}/bin/su -s ${pkgs.stdenv.shell} $ cfg.unprivilegedUser}" else pkgs.stdenv.shell} <<'EOF'
+          ${command}
+          EOF
+        '' else "";
+
+      in (pkgs.writeScript "supervisor-${name}-service" ''
+        #!${pkgs.stdenv.shell} -e
+
+        ${concatStringsSep "\n" (map (name:
+        let
+          dc = getAttr name config.sal.dataContainers;
+          path = getAttr name config.sal.dataContainerPaths;
+        in ''
+        mkdir -m ${dc.mode} -p ${path}
+        ${optionalString (pm.supports.privileged && dc.user != "")
+          "chown $ cfg.unprivilegedUser} ${path}" }
+        '') service.requires.dataContainers)}
+
+        # Setup SIGTERM trap
+        _term() {
+          ${if service.stop.command == "" && service.stop.script == null then
+            ''timeout ${toString service.stop.timeout} \
+              kill -${toString service.stop.stopSignal} ${pm.envNames.mainPid.var} 2>/dev/null''
+          else
+            mkScript config.service.stop
+          }
+        }
+
+        trap _term SIGTERM
+        trap _term SIGINT
+
+        ${mkScript service.preStart}
+        ${if runUnPrivileged service.start then
+          "${pkgs.su}/bin/su -s ${pkgs.stdenv.shell} ${cfg.unprivilegedUser}" else pkgs.stdenv.shell} -c "${
+          if service.start.command!="" then service.start.command
+          else if isDerivation service.start.script then
+            service.start.script else
+            pkgs.writeText "${name}-start" ''
+              #!${pkgs.stdenv.shell}
+              ${service.start.script}
+            ''}" &
+        export ${pm.envNames.mainPid}=$!
+        ${mkScript service.postStart}
+        wait ${pm.envNames.mainPid.var}
+      '');
+      processname = service.start.processName;
+      pidfile = service.pidFile;
+      forking = if service.type == "forking" then true else false;
+      directory = service.workingDirectory;
+      environment = service.environment // {
+        PATH = "${makeSearchPath "bin" service.path}:${makeSearchPath "sbin" service.path}";
+      };
+      stopsignal = service.stop.stopSignal;
+      stopwaitsecs = service.stop.timeout;
+      stopasgroup = (if service.stop.stopMode == "group" then true else false);
+      killasgroup = (if service.stop.stopMode == "mixed" || service.stop.stopMode == "group" then true else false);
+      autorestart =
+        if service.restart == "no" then false else
+        if service.restart == "failure" then "unexpected" else true;
+      exitcodes = service.exitCodes;
+    }) config.sal.services;
+
+    sal.supervisor.config = pkgs.writeText "supervisord.conf" ''
+      [supervisord]
+      pidfile=${cfg.stateDir}/run/supervisord.pid
+      childlogdir=${cfg.stateDir}/log/
+      logfile=${cfg.stateDir}/log/supervisord.log
+
+      [supervisorctl]
+      serverurl = http://localhost:${toString cfg.port}
+
+      [inet_http_server]
+      port = 127.0.0.1:${toString cfg.port}
+
+      [rpcinterface:supervisor]
+      supervisor.rpcinterface_factory = supervisor.rpcinterface:make_main_rpcinterface
+
+      ${concatMapStringsSep "\n" (s: s.section) (attrValues cfg.services)}
+    '';
+
+    sal.dataContainerPaths = mapAttrs (n: dc:
+      "${cfg.stateDir}/${dc.type}/${if dc.name != "" then dc.name else n}"
+    ) config.sal.dataContainers;
+  };
+}
diff --git a/services/process-managers/supervisor/test.nix b/services/process-managers/supervisor/test.nix
new file mode 100644
index 000000000000..1524b3fd2451
--- /dev/null
+++ b/services/process-managers/supervisor/test.nix
@@ -0,0 +1,8 @@
+{ config, pkgs, ... }:
+
+{
+  services.postgresql.enable = true;
+  services.postgresql.package = pkgs.postgresql;
+  services.postgresql.port = 65100;
+  services.mongodb.enable = true;
+}
diff --git a/services/service-config.nix b/services/service-config.nix
new file mode 100644
index 000000000000..b757c25697bf
--- /dev/null
+++ b/services/service-config.nix
@@ -0,0 +1,412 @@
+{ config, lib }:
+
+with lib;
+
+rec {
+
+  commonOptions = {
+
+    description = mkOption {
+      default = "";
+      type = types.str;
+      description = "Description of the sal unit.";
+    };
+
+    extra = mkOption {
+      default = {};
+      type = types.attrsOf types.attrs;
+      description = ''
+        Per process manager extra options passed to each sal unit.
+      '';
+    };
+
+  };
+
+  commandOptions = {
+    command = mkOption {
+      default = "";
+      type = types.str;
+      description = "Command to execute.";
+    };
+
+    script = mkOption {
+      default = null;
+      type = types.nullOr (types.either types.lines types.package);
+      description = "Script to execute.";
+    };
+
+    privileged = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Run command as privileged.";
+    };
+
+    timeout = mkOption {
+      default = 30;
+      type = types.int;
+      description = "Command timeout.";
+    };
+  };
+
+  startOptions = commandOptions // {
+    processName = mkOption {
+      default = "";
+      type = types.str;
+      description = "Name of the process when running command.";
+    };
+  };
+
+  stopOptions = commandOptions // {
+    stopSignal = mkOption {
+      default = "TERM";
+      type = types.either types.str types.int;
+      description = "Signal to stop service.";
+    };
+
+    stopMode = mkOption {
+      default = "group";
+      type = types.enum ["process" "group" "mixed"];
+      description = "Specifies how processes shall be stopped.";
+    };
+  };
+
+  dataContainerOptions = { name, config, ... }: {
+    options = commonOptions // {
+
+      name = mkOption {
+        default = "";
+        type = types.str;
+        description = "Name of data container.";
+      };
+
+      type = mkOption {
+        default = "lib";
+        type = types.enum ["db" "lib" "log" "run"];
+        description = "Type of data container.";
+      };
+
+      mode = mkOption {
+        default = "600";
+        type = types.str;
+        description = "File mode for data container";
+      };
+
+      user = mkOption {
+        default = "";
+        type = types.str;
+        description = "Data container user.";
+      };
+
+      group = mkOption {
+        default = "";
+        type = types.str;
+        description = "Data container group.";
+      };
+
+    };
+
+    config = {
+      name = mkDefault name;
+    };
+
+  };
+
+  socketOptions = commonOptions // {
+
+    listen = mkOption {
+      type = types.str;
+      example = "0.0.0.0:993";
+      description = "Address or file where socket should listen.";
+    };
+
+    type = mkOption {
+      type = types.enum ["inet" "inet6" "unix"];
+      description = "Type of listening socket";
+    };
+
+  };
+
+  userOptions = { name, config, ... }: {
+
+    options = {
+
+      name = mkOption {
+        type = types.str;
+        description = ''
+          The name of the user account. If undefined, the name of the
+          attribute set will be used.
+        '';
+      };
+
+      description = mkOption {
+        type = types.str;
+        default = "";
+        example = "Alice Q. User";
+        description = ''
+          A short description of the user account, typically the
+          user's full name.  This is actually the “GECOS” or “comment”
+          field in <filename>/etc/passwd</filename>.
+        '';
+      };
+
+      uid = mkOption {
+        type = with types; nullOr int;
+        default = null;
+        description = ''
+          The account UID. If the UID is null, a free UID is picked on
+          activation.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "nogroup";
+        description = "The user's primary group.";
+      };
+
+      extraGroups = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "The user's auxiliary groups.";
+      };
+
+      home = mkOption {
+        type = types.str;
+        default = "/var/empty";
+        description = "The user's home directory.";
+      };
+
+      shell = mkOption {
+        type = types.str;
+        default = "/run/current-system/sw/sbin/nologin";
+        description = "The path to the user's shell.";
+      };
+
+      createHome = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If true, the home directory will be created automatically. If this
+          option is true and the home directory already exists but is not
+          owned by the user, directory owner and group will be changed to
+          match the user.
+        '';
+      };
+
+      useDefaultShell = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If true, the user's shell will be set to
+          <option>users.defaultUserShell</option>.
+        '';
+      };
+
+    };
+
+    config = {
+      name = mkDefault name;
+    };
+
+  };
+
+  serviceOptions =  { name, config, ... }: {
+    options = commonOptions // {
+      name = mkOption {
+        type = types.str;
+        description = ''
+          The name of the service.
+        '';
+      };
+
+      platforms = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        description = ''
+          List of supported service platforms.
+        '';
+      };
+
+      type = mkOption {
+        default = "simple";
+        type = types.enum ["simple" "one-shot" "forking"];
+        description = "Type of serivce.";
+      };
+
+      environment = mkOption {
+        default = {};
+        type = types.attrsOf types.str;
+        example = { PATH = "/foo/bar/bin"; LANG = "nl_NL.UTF-8"; };
+        description = "Environment variables passed to the service's processes.";
+      };
+
+      path = mkOption {
+        default = [];
+        description = ''
+          Packages added to the service's <envar>PATH</envar>
+          environment variable.  Both the <filename>bin</filename>
+          and <filename>sbin</filename> subdirectories of each
+          package are added.
+        '';
+      };
+
+      pidFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Service PID file path.
+        '';
+      };
+
+      user = mkOption {
+        default = "";
+        type = types.str;
+        description = "Run service under speciffic user.";
+      };
+
+      group = mkOption {
+        default = "";
+        type = types.str;
+        description = "Run service under speciffic group.";
+      };
+
+      start = mkOption {
+        default = {};
+        type = types.nullOr types.optionSet;
+        options = [ startOptions ];
+        description = "Command to start service";
+      };
+
+      stop = mkOption {
+        default = {};
+        type = types.nullOr types.optionSet;
+        options = [ stopOptions ];
+        description = "Command to stop service";
+      };
+
+      reload = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to reload service";
+      };
+
+      preStart = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to execute before service start.";
+      };
+
+      postStart = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to execute after service start.";
+      };
+
+      postStop = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to execute after service stop.";
+      };
+
+      workingDirectory = mkOption {
+        default = null;
+        type = types.nullOr types.path;
+        description = "Service working directory.";
+      };
+
+      restart = mkOption {
+        default = "no";
+        type = types.enum ["success" "failure" "always" "no"];
+        description = "Condition when to restart a service.";
+      };
+
+      exitCodes = mkOption {
+        default = [0 1 2 15 13];
+        type = types.listOf types.int;
+        description = "List of exit codes.";
+      };
+
+      requires = {
+        services = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            List of service dependencies.
+          '';
+        };
+
+        sockets = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            List of socket names required by service.
+          '';
+        };
+
+        dataContainers = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            List of data container names required by service.
+          '';
+        };
+
+        ports = mkOption {
+          default = [];
+          type = types.listOf (types.either types.int types.attrs);
+          apply = ports: map (el:
+            if isInt el then {number = el; type = "tcp";} else el
+          ) ports;
+          example = [ 80 {number = 53; type = "udp";} ];
+          description = ''
+            List of free ports required by service.
+          '';
+        };
+
+        strictUsersAndGroups = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Requires that service must run under speciffic user and group
+            speciffied with user and group parameter. This is for services where
+            user and group can't be changed.
+          '';
+        };
+
+        dropPrivileges = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether service requires that it's phases are run with dropped
+            privileges. This is required by some services, which cannot run as
+            privileged(as root).
+          '';
+        };
+
+        networking = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether service requires networking.
+          '';
+        };
+
+        displayManager = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether service requires display manager.
+          '';
+        };
+      };
+    };
+
+    config = {
+      name = mkDefault name;
+    };
+  };
+}
diff --git a/services/services.nix b/services/services.nix
new file mode 100644
index 000000000000..456febeabc2b
--- /dev/null
+++ b/services/services.nix
@@ -0,0 +1,186 @@
+{ config, options, lib, pkgs,  ... }:
+
+with lib;
+with import ./service-config.nix { inherit config lib; };
+
+let
+  pm = config.sal.processManager;
+
+  serviceConfig = { name, config, ... }: {
+    config = mkMerge [
+      {
+        path = [
+          pkgs.coreutils
+          pkgs.findutils
+          pkgs.gnugrep
+          pkgs.gnused
+        ];
+      }
+    ];
+  };
+
+in {
+  options = {
+    sal.services = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ serviceOptions serviceConfig ];
+      description = "Definition of sal services.";
+    };
+
+    sal.sockets = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ socketOptions ];
+      description = "Definition of sal sockets.";
+    };
+
+    sal.dataContainers = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ dataContainerOptions ];
+      description = "Definition of sal data containers.";
+    };
+
+    sal.dataContainerPaths = mkOption {
+      default = [];
+      type = types.attrsOf types.path;
+      description = "Paths to data containers.";
+    };
+
+    sal.systemName = mkOption {
+      type = types.str;
+      description = "Name of the system sal is providing services for.";
+      example = "nixos";
+    };
+
+    sal.processManager.name = mkOption {
+      type = types.str;
+      description = "Name of the process manager.";
+    };
+
+    sal.processManager.supports = {
+      platforms = mkOption {
+        default = [ pkgs.lib.stdenv.system ];
+        type = types.listOf types.str;
+        description = "List of supported platforms by process manager.";
+      };
+
+      fork = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process mananager supports processes that forks themselves.";
+      };
+
+      syslog = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process manager has syslog.";
+      };
+
+      privileged = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process manager is running with system privileges.";
+      };
+
+      users = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process manager supports user creation.";
+      };
+
+      dropPrivileges = mkOption {
+        default = config.sal.processManager.supports.users;
+        type = types.bool;
+        description = "Whether process manager can drop privileges.";
+      };
+
+      socketTypes = mkOption {
+        default = [];
+        type = types.enum ["inet" "inet6" "unix"];
+        description = "List of supported socket types";
+      };
+
+      networkNamespaces = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether services run in separated network namespaces.";
+      };
+    };
+
+    sal.processManager.envNames = mkOption {
+      default = {};
+      apply = el: mapAttrs (n: v: {outPath = v; var = "\$" + v;}) el;
+      type = types.attrsOf types.str;
+      description = ''
+        Environment variable names. If you suffix argument with .var
+        you will get environment variable in it's variable form.
+      '';
+    };
+  };
+
+  config = {
+    assertions =
+      # Check services
+      (flatten (mapAttrsToList (n: s:
+        [
+          # Check platforms
+          {
+            assertion =
+              any (p: contains p pm.supports.platforms) s.platforms;
+            message =
+              "Service ${n} is not supported on any of the platforms that ${pm.name} supports.";
+          }
+
+          # Check drop privileges
+          {
+            assertion =
+              !s.requires.dropPrivileges ||
+              (s.requires.dropPrivileges && pm.supports.dropPrivileges);
+            message =
+              "Service ${n} requires to drop privileges and ${pm.name} has no sane way to do that.";
+          }
+
+          # Check strict users and groups
+          {
+            assertion =
+              !s.requires.strictUsersAndGroups ||
+              (s.requires.strictUsersAndGroups && pm.supports.users);
+            message =
+              "Service ${n} requires strict users and groups and ${pm.name} has no users support.";
+          }
+        ] ++
+
+        # Check privileges
+        (
+          map (cmd: {
+            assertion =
+              s."${cmd}" == null ||
+              !s."${cmd}".privileged ||
+              (s."${cmd}".privileged && pm.supports.privileged);
+            message =
+              "Service ${n} command for ${cmd} can only start with systems privilges and ${pm.name} does not seem to have them";
+          })
+          ["start" "stop" "reload" "preStart" "postStart" "postStop"]
+        ) ++
+
+        # Check ports
+        (
+          map (port: mapAttrsToList (n2: s2: {
+            assertion =
+              !(contains port s2.requires.ports && !pm.supports.networkNamespaces);
+            message =
+              "Service ${n} ports clash with service ${n2} ports and ${pm.name} does not support network namespaces.";
+          }) (filterAttrs (n2: s2: s2 != s) config.sal.services)) s.requires.ports
+        )
+      ) config.sal.services)) ++
+
+      # Check sockets
+      (mapAttrsToList (n: v: [{
+        assertion = contains v.type pm.supports.socketTypes;
+        message = "Socket ${n} with type ${v.type} is not supported on ${pm.name}.";
+      }]) config.sal.sockets);
+
+  };
+}
