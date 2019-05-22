From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bepasty: Kind of modernize the module
Date: Wed, 22 May 2019 13:08:50 +0000
Message-ID: <61883.patch.cb7f641b21b7@nixpkgs.nixlore.dev>
In-Reply-To: <61883@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883/commits/cb7f641b21b753259b6c8dcec48f9c18a2c01f09
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to Python 3 which fixes bepasty not being found (and requires a
patch to work which is already on bepasty master)
- Remove the enable option
- Hardcode directories and let systemd manage permissions
- Sandbox the service using systemd
- Switch to a dynamic user and run nothing as root (except for preStart)
- Allow users to set permissions without adding them to the store
(extraConfigFile)
- Make assertion more clear
---
 nixos/modules/misc/ids.nix              |   4 +-
 nixos/modules/rename.nix                |   5 ++
 nixos/modules/services/misc/bepasty.nix | 106 +++++++++++-------------
 pkgs/tools/misc/bepasty/default.nix     |  10 +++
 4 files changed, 67 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 5b7fa5d2b98f..7b716ef1e791 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -240,7 +240,7 @@
       xtreemfs = 212;
       calibre-server = 213;
       heapster = 214;
-      bepasty = 215;
+      # bepasty = 215; # unused
       # pumpio = 216; # unused, removed 2018-02-24
       nm-openvpn = 217;
       mathics = 218;
@@ -548,7 +548,7 @@
       #kibana = 211;
       xtreemfs = 212;
       calibre-server = 213;
-      bepasty = 215;
+      # bepasty = 215; # unused
       # pumpio = 216; # unused, removed 2018-02-24
       nm-openvpn = 217;
       mathics = 218;
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index b2c030fb7791..2703021e10e8 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -238,6 +238,11 @@ with lib;
     # binfmt
     (mkRenamedOptionModule [ "boot" "binfmtMiscRegistrations" ] [ "boot" "binfmt" "registrations" ])
 
+    # bepasty
+    (mkRemovedOptionModule [ "services" "bepasty" "enable" ] "bepasty will now be enabled when creating a server")
+    (mkRemovedOptionModule [ "services" "bepasty" "dataDir" ] "bepasty dataDir is now hardcoded to /var/lib/bepasty-$name and permissions are managed by systemd.")
+    (mkRemovedOptionModule [ "services" "bepasty" "workDir" ] "bepasty workDir is now hardcoded to /run/bepasty-$name and permissions are managed by systemd.")
+
   ] ++ (flip map [ "blackboxExporter" "collectdExporter" "fritzboxExporter"
                    "jsonExporter" "minioExporter" "nginxExporter" "nodeExporter"
                    "snmpExporter" "unifiExporter" "varnishExporter" ]
diff --git a/nixos/modules/services/misc/bepasty.nix b/nixos/modules/services/misc/bepasty.nix
index 87d360681445..ae5d9b06cfaf 100644
--- a/nixos/modules/services/misc/bepasty.nix
+++ b/nixos/modules/services/misc/bepasty.nix
@@ -5,20 +5,15 @@ let
   gunicorn = pkgs.python3Packages.gunicorn;
   bepasty = pkgs.bepasty;
   gevent = pkgs.python3Packages.gevent;
-  python = pkgs.python3Packages.python;
+  python = pkgs.python3;
   cfg = config.services.bepasty;
-  user = "bepasty";
-  group = "bepasty";
-  default_home = "/var/lib/bepasty";
 in
 {
   options.services.bepasty = {
-    enable = mkEnableOption "Bepasty servers";
-
     servers = mkOption {
       default = {};
       description = ''
-        configure a number of bepasty servers which will be started with
+        Configure a number of bepasty servers which will be started with
         gunicorn.
         '';
       type = with types ; attrsOf (submodule ({ config, ... } : {
@@ -34,18 +29,10 @@ in
             default = "127.0.0.1:8000";
           };
 
-          dataDir = mkOption {
-            type = types.str;
-            description = ''
-              Path to the directory where the pastes will be saved to
-              '';
-            default = default_home+"/data";
-          };
-
           defaultPermissions = mkOption {
             type = types.str;
             description = ''
-              default permissions for all unauthenticated accesses.
+              Default permissions for all unauthenticated accesses.
               '';
             example = "read,create,delete";
             default = "read";
@@ -68,17 +55,27 @@ in
               '';
           };
 
+          extraConfigFile = mkOption {
+            type = types.nullOr types.str;
+            description = ''
+              File that is appended to the default configuration.
+              May help you to keep your permissions out of your nix store.
+              '';
+            default = null;
+            example = "/var/lib/secrets/bepasty/permissions.conf";
+          };
+
           secretKey = mkOption {
-            type = types.str;
+            type = types.nullOr types.str;
+            default = null;
             description = ''
-              server secret for safe session cookies, must be set.
+              Server secret for safe session cookies, must be set.
 
               Warning: this secret is stored in the WORLD-READABLE Nix store!
 
               It's recommended to use <option>secretKeyFile</option>
               which takes precedence over <option>secretKey</option>.
               '';
-            default = "";
           };
 
           secretKeyFile = mkOption {
@@ -93,20 +90,10 @@ in
               defaults to a file in the WORLD-READABLE Nix store containing that secret.
               '';
           };
-
-          workDir = mkOption {
-            type = types.str;
-            description = ''
-              Path to the working directory (used for config and pidfile).
-              Defaults to the users home directory.
-              '';
-            default = default_home;
-          };
-
         };
         config = {
           secretKeyFile = mkDefault (
-            if config.secretKey != ""
+            if config.secretKey != null
             then toString (pkgs.writeTextFile {
               name = "bepasty-secret-key";
               text = config.secretKey;
@@ -118,10 +105,15 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (cfg.servers != {}) {
 
     environment.systemPackages = [ bepasty ];
 
+    assertions = mapAttrsToList (name: config: {
+      assertion = config.secretKey != null || config.secretKeyFile != null;
+      message = "The ${name} bepasty server has neither a secret key nor a secret key file.";
+    }) cfg.servers;
+
     # creates gunicorn systemd service for each configured server
     systemd.services = mapAttrs' (name: server:
       nameValuePair ("bepasty-server-${name}-gunicorn")
@@ -136,48 +128,50 @@ in
               extraLibs = [ bepasty gevent ];
             };
           in {
-            BEPASTY_CONFIG = "${server.workDir}/bepasty-${name}.conf";
+            BEPASTY_CONFIG = "/tmp/bepasty.conf";
             PYTHONPATH= "${penv}/${python.sitePackages}/";
           };
 
           serviceConfig = {
             Type = "simple";
-            PrivateTmp = true;
-            ExecStartPre = assert server.secretKeyFile != null; pkgs.writeScript "bepasty-server.${name}-init" ''
-              #!/bin/sh
-              mkdir -p "${server.workDir}"
-              mkdir -p "${server.dataDir}"
-              chown ${user}:${group} "${server.workDir}" "${server.dataDir}"
-              cat > ${server.workDir}/bepasty-${name}.conf <<EOF
+            ProtectSystem = "strict";
+            PrivateHome = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectControlGroups = true;
+            CapabilityBoundingSet = "";
+            NoNewPrivileges = true;
+            LockPersonality = true;
+            RestrictRealtime = true;
+            PrivateMounts = true;
+            PrivateUsers = true;
+            DynamicUser = true;
+            StateDirectory = "bepasty-${name}";
+            RuntimeDirectory = "bepasty-${name}";
+
+            ExecStartPre = "+" + pkgs.writeShellScriptBin "bepasty-${name}-prestart" ''
+              cat > /tmp/bepasty.conf <<EOF
               SITENAME="${name}"
-              STORAGE_FILESYSTEM_DIRECTORY="${server.dataDir}"
+              STORAGE_FILESYSTEM_DIRECTORY="/var/lib/bepasty-${name}"
               SECRET_KEY="$(cat "${server.secretKeyFile}")"
               DEFAULT_PERMISSIONS="${server.defaultPermissions}"
               ${server.extraConfig}
+              ${optionalString (server.extraConfigFile != null) ''$(cat "${server.extraConfigFile}")''}
               EOF
-            '';
+
+              # This will allow the dynamic user to access the file (we don't know the username yet).
+              # It's not too insecure as we have a private /tmp directory that is only root-accessible.
+              chmod 444 /tmp/bepasty.conf
+            '' + "/bin/bepasty-${name}-prestart";
+
             ExecStart = ''${gunicorn}/bin/gunicorn bepasty.wsgi --name ${name} \
-              -u ${user} \
-              -g ${group} \
               --workers 3 --log-level=info \
               --bind=${server.bind} \
-              --pid ${server.workDir}/gunicorn-${name}.pid \
+              --pid /run/bepasty-${name}/gunicorn.pid \
               -k gevent
             '';
           };
         })
     ) cfg.servers;
-
-    users.users = [{
-      uid = config.ids.uids.bepasty;
-      name = user;
-      group = group;
-      home = default_home;
-    }];
-
-    users.groups = [{
-      name = group;
-      gid = config.ids.gids.bepasty;
-    }];
   };
 }
diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
index a1e9f21c52cc..fa19f246b94a 100644
--- a/pkgs/tools/misc/bepasty/default.nix
+++ b/pkgs/tools/misc/bepasty/default.nix
@@ -1,4 +1,5 @@
 { python3Packages
+, fetchpatch
 , lib
 }:
 
@@ -11,6 +12,15 @@ buildPythonPackage rec {
   pname = "bepasty";
   version = "0.5.0";
 
+  patches = [
+    # Fix for bytes under Python 3
+    # See https://github.com/bepasty/bepasty-server/issues/200
+    (fetchpatch {
+      url = "https://github.com/bepasty/bepasty-server/commit/4678896d71ae9e217e34e25600494ce5b740d922.patch";
+      sha256 = "031j17l07qg2k31x3dpjjasmampj54izndvd1xlfianbg4v67wcq";
+    })
+  ];
+
   propagatedBuildInputs = [
     flask
     pygments
