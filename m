From: "Klaus Frank" <git@frank.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/monero: remove dataDir
Date: Wed, 02 Dec 2026 22:20:05 +0000
Message-ID: <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
In-Reply-To: <596832@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832/commits/7cc010c87b19cb4141abd9b4a02b9f5f380ece94
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/monero.nix | 56 ++++++--------------
 1 file changed, 17 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index f1932ae391f4..2e3074ff6f99 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -12,28 +12,11 @@ let
 
   login = (cfg.rpc.user != null && cfg.rpc.password != null);
 
-  # Everything monerod ever writes - the generated config, the chain and, since
-  # the generated config pins `log-file=/dev/stdout`, its logs too - lives under
-  # `dataDir`, so that single path decides both what the sandbox has to keep
-  # writable and which protections would hide the daemon's own files.
-  dataDirInVarLib = lib.strings.hasPrefix "/var/lib/" cfg.dataDir;
-
-  # `ProtectHome=` hides /home, /root and /run/user from the service. A data
-  # directory below one of those (the option is free-form and even becomes the
-  # daemon's home directory) would be hidden along with the chain, so this one
-  # protection has to follow where `dataDir` points instead of being fixed.
-  protectedHomePaths = [
-    "/home"
-    "/root"
-    "/run/user"
-  ];
-  dataDirInHome = lib.any (path: lib.strings.hasPrefix "${path}/" cfg.dataDir) protectedHomePaths;
-
   configFile =
     with cfg;
     pkgs.writeText "monero.conf" ''
       log-file=/dev/stdout
-      data-dir=${dataDir}
+      data-dir=/var/lib/monero
 
       ${lib.optionalString mining.enable ''
         start-mining=${mining.address}
@@ -76,25 +59,20 @@ in
 
   ###### interface
 
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "monero"
+      "dataDir"
+    ] "This option has been removed. Create a (bind) mount to /var/lib/monero instead.")
+  ];
+
   options = {
 
     services.monero = {
 
       enable = lib.mkEnableOption "Monero node daemon";
 
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/monero";
-        description = ''
-          The directory where Monero stores its data files.
-
-          This is the only location the daemon writes to, so it also decides how far
-          the service can be sandboxed: below `/home`, `/root` or `/run/user` it would
-          be hidden by `ProtectHome=`, which is therefore turned off for such a
-          directory.
-        '';
-      };
-
       banlist = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
@@ -301,8 +279,8 @@ in
       isSystemUser = true;
       group = "monero";
       description = "Monero daemon user";
-      home = cfg.dataDir;
-      createHome = !(lib.strings.hasPrefix "/var/lib/" cfg.dataDir);
+      home = "/var/lib/monero";
+      createHome = false;
     };
 
     users.groups.monero = { };
@@ -316,7 +294,7 @@ in
         umask 077
         ${pkgs.envsubst}/bin/envsubst \
           -i ${configFile} \
-          -o ${cfg.dataDir}/monerod.conf
+          -o /var/lib/monero/monerod.conf
       '';
 
       serviceConfig = {
@@ -328,7 +306,7 @@ in
         # counts: it asks for the full dataset instead of only the cache.
         Environment = lib.optional cfg.randomxFullMem "MONERO_RANDOMX_FULL_MEM=1";
 
-        ExecStart = "${lib.getExe' pkgs.monero-cli "monerod"} --config-file=${cfg.dataDir}/monerod.conf";
+        ExecStart = "${lib.getExe' pkgs.monero-cli "monerod"} --config-file=/var/lib/monero/monerod.conf";
 
         # systemd hands the pipe over as standard input. Reading a descriptor it was
         # given needs no socket of its own, so this does not widen
@@ -342,9 +320,9 @@ in
           0
           1
         ];
-        StateDirectory = lib.mkIf dataDirInVarLib (lib.strings.removePrefix "/var/lib/" cfg.dataDir);
-        ReadWritePaths = lib.mkIf (!dataDirInVarLib) [ cfg.dataDir ];
-        WorkingDirectory = "${cfg.dataDir}";
+        StateDirectory = "monero";
+        ReadWritePaths = [ "/var/lib/monero" ];
+        WorkingDirectory = "/var/lib/monero";
 
         # An empty assignment *clears* the bounding set; leaving the setting out
         # would instead inherit it unchanged from the service manager. Nothing here
@@ -365,7 +343,7 @@ in
         ProtectClock = lib.mkDefault true;
         # Not simply `true`: that hides /home, /root and /run/user, and a data
         # directory below one of those would take the chain with it.
-        ProtectHome = lib.mkDefault (!dataDirInHome);
+        ProtectHome = lib.mkDefault true;
         ProtectHostname = lib.mkDefault true;
         ProtectSystem = lib.mkDefault "strict";
         ProtectControlGroups = lib.mkDefault true;
