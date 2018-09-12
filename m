From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alertmanager service: add stateDir option
Date: Wed, 12 Sep 2018 12:37:41 +0000
Message-ID: <46571.patch.6d7713a08172@nixpkgs.nixlore.dev>
In-Reply-To: <46571@nixpkgs.nixlore.dev>
References: <46571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46571/commits/6d7713a08172afa238e680278b057899ec073868
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/alertmanager.nix    | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index e007a647c96a..3e8be2820e6e 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -16,7 +16,7 @@ in {
 
       user = mkOption {
         type = types.str;
-        default = "nobody";
+        default = "alertmanager";
         description = ''
           User name under which Alertmanager shall be run.
         '';
@@ -24,12 +24,20 @@ in {
 
       group = mkOption {
         type = types.str;
-        default = "nogroup";
+        default = "alertmanager";
         description = ''
           Group under which Alertmanager shall be run.
         '';
       };
 
+      stateDir = mkOption {
+        type = types.str;
+        default = "/var/lib/alertmanager";
+        description = ''
+          Directory where alertmanager saves its state, i.e. silences.
+        '';
+      };
+
       configuration = mkOption {
         type = types.attrs;
         default = {};
@@ -114,6 +122,13 @@ in {
   config = mkIf cfg.enable {
     networking.firewall.allowedTCPPorts = optional cfg.openFirewall cfg.port;
 
+    users.extraUsers."${cfg.user}".group = cfg.group;
+    users.extraGroups."${cfg.group}" = { };
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.stateDir} 0770 ${cfg.user} ${cfg.group} -"
+    ];
+
     systemd.services.alertmanager = {
       wantedBy = [ "multi-user.target" ];
       after    = [ "network.target" ];
@@ -122,6 +137,7 @@ in {
           --config.file ${alertmanagerYml} \
           --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
           --log.level ${cfg.logLevel} \
+          --storage.path ${cfg.stateDir} \
           ${optionalString (cfg.webExternalUrl != null) ''--web.external-url ${cfg.webExternalUrl}''} \
           ${optionalString (cfg.logFormat != null) "--log.format ${cfg.logFormat}"} \
           ${toString (map (peer: "--mesh.peer ${peer}:6783") cfg.meshPeers)}
@@ -132,7 +148,7 @@ in {
         Group = cfg.group;
         Restart  = "always";
         PrivateTmp = true;
-        WorkingDirectory = "/tmp";
+        WorkingDirectory = cfg.stateDir;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       };
     };
