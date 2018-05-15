From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkt: run api service and make socket activatable
Date: Tue, 15 May 2018 01:32:21 +0000
Message-ID: <40534.patch.5d710f37e2c1@nixpkgs.nixlore.dev>
In-Reply-To: <40534@nixpkgs.nixlore.dev>
References: <40534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40534/commits/5d710f37e2c17ee0670ea1ee7d89f7415cca1858
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/rkt.nix | 107 +++++++++++++++++++++++----
 1 file changed, 93 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/virtualisation/rkt.nix b/nixos/modules/virtualisation/rkt.nix
index 98be4f680c3a..25f2e70bf6af 100644
--- a/nixos/modules/virtualisation/rkt.nix
+++ b/nixos/modules/virtualisation/rkt.nix
@@ -4,11 +4,19 @@ with lib;
 
 let
   cfg = config.virtualisation.rkt;
+  dataDir = "/var/lib/rkt";
+
 in
 {
   options.virtualisation.rkt = {
     enable = mkEnableOption "rkt metadata service";
 
+    useSocketActivation = mkOption {
+      default = false;
+      type = types.bool;
+      description = "Only run the service on demand.";
+    };
+
     gc = {
       automatic = mkOption {
         default = true;
@@ -39,26 +47,97 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.rkt ];
-
-    systemd.services.rkt = {
-      description = "rkt metadata service";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.rkt}/bin/rkt metadata-service";
+    environment.systemPackages = with pkgs; [ rkt ];
+
+    systemd.services = {
+      rkt-api = {
+        description = "rkt api service";
+        wantedBy = lib.mkIf (!cfg.useSocketActivation) [ "multi-user.target" ];
+        after = [ "network.target" "rkt-api-tcp.socket" ];
+        requires = [ "rkt-api-tcp.socket" ];
+        serviceConfig = {
+          ExecStart = "${pkgs.rkt}/bin/rkt api-service";
+          DynamicUser = true;
+          SupplementaryGroups = [ "rkt" ];
+          ReadWritePaths = dataDir;
+        };
+      };
+
+      rkt-metadata = {
+        description = "rkt metadata service";
+        wantedBy = lib.mkIf (!cfg.useSocketActivation) [ "multi-user.target" ];
+        after = [ "network.target" "rkt-metadata.socket" ];
+        requires = [ "rkt-metadata.socket" ];
+        serviceConfig = {
+          ExecStart = "${pkgs.rkt}/bin/rkt metadata-service";
+        };
+      };
+
+      rkt-gc = {
+        description = "rkt garbage collection";
+        startAt = optionalString cfg.gc.automatic cfg.gc.dates;
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${pkgs.rkt}/bin/rkt gc ${cfg.gc.options}";
+        };
       };
     };
 
-    systemd.services.rkt-gc = {
-      description = "rkt garbage collection";
-      startAt = optionalString cfg.gc.automatic cfg.gc.dates;
-      serviceConfig = {
-        Type = "oneshot";
-        ExecStart = "${pkgs.rkt}/bin/rkt gc ${cfg.gc.options}";
+    systemd.sockets = {
+      rkt-api-tcp = {
+        description = "rkt api service socket";
+        wantedBy = lib.mkIf cfg.useSocketActivation [ "sockets.target" ];
+        partOf = [ "rkt-api.service" ];
+        socketConfig = {
+          ListenStream = [ "127.0.0.1:15441" ] ++ lib.optional config.networking.enableIPv6 "[::1]:15441";
+          Service = "rkt-api.service";
+          BindIPv6Only = lib.mkIf config.networking.enableIPv6 "both";
+        };
+      };
+
+      rkt-metadata = {
+        description = "rkt metadata service socket";
+        wantedBy = lib.mkIf cfg.useSocketActivation [ "sockets.target" ];
+        partOf = [ "rkt-metadata.service" ];
+        socketConfig = {
+          ListenStream = "/run/rkt/metadata-svc.sock";
+          SocketMode = "0660";
+          SocketUser = "root";
+          SocketGroup = "root";
+          RemoveOnStop = true;
+        };
       };
     };
 
+    systemd.tmpfiles.rules = [
+      "d ${dataDir} 2750 root rkt"
+      "d ${dataDir}/tmp 2750 root rkt"
+
+      "d ${dataDir}/cas 2770 root rkt"
+      "d ${dataDir}/cas/db 2770 root rkt"
+      "f ${dataDir}/cas/db/ql.db 0660 root rkt"
+      # the ql database uses a WAL file whose name is generated from the sha1 hash of
+      # the database name
+      "f ${dataDir}/cas/db/.34a8b4c1ad933745146fdbfef3073706ee571625 0660 root rkt"
+      "d ${dataDir}/cas/imagelocks 2770 root rkt"
+      "d ${dataDir}/cas/imageManifest 2770 root rkt"
+      "d ${dataDir}/cas/blob 2770 root rkt"
+      "d ${dataDir}/cas/tmp 2770 root rkt"
+      "d ${dataDir}/cas/tree 2700 root rkt"
+      "d ${dataDir}/cas/treestorelocks 2700 root rkt"
+      "d ${dataDir}/locks 2750 root rkt"
+
+      "d ${dataDir}/pods 2750 root rkt"
+      "d ${dataDir}/pods/embryo 2750 root rkt"
+      "d ${dataDir}/pods/prepare 2750 root rkt"
+      "d ${dataDir}/pods/prepared 2750 root rkt"
+      "d ${dataDir}/pods/run 2750 root rkt"
+      "d ${dataDir}/pods/exited-garbage 2750 root rkt"
+      "d ${dataDir}/pods/garbage 2750 root rkt"
+
+      # "d /etc/rkt 2775 root rkt-admin"
+    ];
+
     users.extraGroups.rkt = {};
   };
 }
