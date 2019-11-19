From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: 'configText' -> 'configFile' and final config in /etc
Date: Tue, 19 Nov 2019 12:11:38 +0000
Message-ID: <73751.patch.829919a180ea@nixpkgs.nixlore.dev>
In-Reply-To: <73751@nixpkgs.nixlore.dev>
References: <73751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73751/commits/829919a180ea2b1278c7a7c339a75f1ca01fc1b9
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix                       |  1 +
 .../services/monitoring/prometheus/default.nix | 18 +++++++++++-------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 7d8cf55b827a..2467a261c945 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -57,6 +57,7 @@ with lib;
       please use 'services.prometheus2.alertmanagers' instead.
     '')
     (mkRenamedOptionModule [ "services" "prometheus2" ] [ "services" "prometheus" ])
+    (mkRemovedOptionModule [ "services" "prometheus" "configText" ] "Use services.prometheus.configFile in combination with pkgs.writeText instead.")
     (mkRenamedOptionModule [ "services" "tor" "relay" "portSpec" ] [ "services" "tor" "relay" "port" ])
     (mkRenamedOptionModule [ "services" "vmwareGuest" ] [ "virtualisation" "vmware" "guest" ])
     (mkRenamedOptionModule [ "jobs" ] [ "systemd" "services" ])
diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 191c0bff9c84..baa263091e0b 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -37,14 +37,16 @@ let
   };
 
   prometheusYml = let
-    yml = if cfg.configText != null then
-      pkgs.writeText "prometheus.yml" cfg.configText
+    yml = if cfg.configFile != null
+      then cfg.configFile
       else generatedPrometheusYml;
     in promtoolCheck "check config" "prometheus.yml" yml;
 
+  etcConfPath = "prometheus/prometheus.yml";
+
   cmdlineArgs = cfg.extraFlags ++ [
     "--storage.tsdb.path=${workingDir}/data/"
-    "--config.file=${prometheusYml}"
+    "--config.file=/etc/${etcConfPath}"
     "--web.listen-address=${cfg.listenAddress}"
     "--alertmanager.notification-queue-capacity=${toString cfg.alertmanagerNotificationQueueCapacity}"
     "--alertmanager.timeout=${toString cfg.alertmanagerTimeout}s"
@@ -508,12 +510,12 @@ in {
       '';
     };
 
-    configText = mkOption {
-      type = types.nullOr types.lines;
+    configFile = mkOption {
+      type = types.nullOr types.path;
       default = null;
       description = ''
-        If non-null, this option defines the text that is written to
-        prometheus.yml. If null, the contents of prometheus.yml is generated
+        If non-null, this option defines the the path to prometheus.yml.
+        If null, the contents of prometheus.yml is generated
         from the structured config options.
       '';
     };
@@ -599,6 +601,7 @@ in {
   };
 
   config = mkIf cfg.enable {
+    environment.etc.${etcConfPath}.source = prometheusYml;
     users.groups.prometheus.gid = config.ids.gids.prometheus;
     users.users.prometheus = {
       description = "Prometheus daemon user";
@@ -608,6 +611,7 @@ in {
     systemd.services.prometheus = {
       wantedBy = [ "multi-user.target" ];
       after    = [ "network.target" ];
+      restartTriggers = [ prometheusYml ];
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/prometheus" +
           optionalString (length cmdlineArgs != 0) (" \\\n  " +
