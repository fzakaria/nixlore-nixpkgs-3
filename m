From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: add predictionio service
Date: Sat, 11 Jul 2015 12:14:38 +0000
Message-ID: <8745.patch.f900029e1a4c@nixpkgs.nixlore.dev>
In-Reply-To: <8745@nixpkgs.nixlore.dev>
References: <8745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8745/commits/f900029e1a4c0aaf26a7c86736c0ec2e5d8285f8
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                   |  2 +
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/misc/predictionio.nix | 74 ++++++++++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/services/misc/predictionio.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 88c860110179..468d358a0e78 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -226,6 +226,7 @@
       gitit = 202;
       riemanntools = 203;
       subsonic = 204;
+      predictionio = 205;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -430,6 +431,7 @@
       gitit = 202;
       riemanntools = 203;
       subsonic = 204;
+      predictionio = 205;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f74b16f678fd..1b2743563341 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -212,6 +212,7 @@
   ./services/misc/parsoid.nix
   ./services/misc/phd.nix
   ./services/misc/plex.nix
+  ./services/misc/predictionio.nix
   ./services/misc/redmine.nix
   ./services/misc/rippled.nix
   ./services/misc/ripple-rest.nix
diff --git a/nixos/modules/services/misc/predictionio.nix b/nixos/modules/services/misc/predictionio.nix
new file mode 100644
index 000000000000..9aea8f987df2
--- /dev/null
+++ b/nixos/modules/services/misc/predictionio.nix
@@ -0,0 +1,74 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.predictionio;
+
+  homeDir = "/var/lib/predictionio";
+
+  pio-env = pkgs.writeText "pio-env.sh" ''
+    #!/bin/sh
+    SPARK_HOME=${cfg.sparkDistDir}
+    PIO_FS_BASEDIR=${homeDir}/.pio_store
+    PIO_FS_ENGINESDIR=$PIO_FS_BASEDIR/engines
+    PIO_FS_TMPDIR=$PIO_FS_BASEDIR/tmp
+  '';
+
+in
+
+{
+
+  options.services.predictionio = {
+    
+    enable = mkEnableOption "Enable PredictionIO service.";
+  
+    sparkDistDir = mkOption {
+      default = pkgs.spark + "/lib/" + pkgs.spark.name + "-bin-cdh4/";
+      type = types.path;
+      description = "Path to the spark distribution bundle.";
+    };
+    
+    metaSource = mkOption {
+      type = types.enum [ "postgresql" "mysql" "elasticsearch" ];
+      default = "elasticsearch";
+      description = "Meta data is used by PredictionIO to store engine training and evaluation information.";
+    };
+
+    modelSource = mkOption {
+      type = types.enum [ "postgresql" "mysql" "hdfs" "localfs" ];
+      default = "hdfs";
+      description = "Model data is used by PredictionIO for automatic persistence of trained models.";
+    };
+
+    eventSource = mkOption {
+      type = types.enum [ "postgresql" "mysql" "hbase" ];
+      default = "hbase";
+      description = "Event data is used by the Event Server to collect events, and by engines to source data.";
+    };
+
+  };
+
+  config = mkdIf cfg.enable {
+
+    users.extraUsers.predictionio = {
+      group = config.users.extraGroups.predictionio.name;
+      description = "PredictionIO user";
+      home = homeDir;
+      createHome = true;
+      uid = config.ids.uids.predictionio;
+    };
+
+    users.extraGroups.predictionio.gid = config.ids.gids.predictionio;
+    
+    systemd.services.predictionio = let
+      uid = toString config.ids.uids.predictionio;
+      gid = toString config.ids.gids.predictionio;
+    in {
+      description = "PredictionIO Machine Learning Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
