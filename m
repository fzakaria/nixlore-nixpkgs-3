From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/logstash: run as dedicated user
Date: Sat, 30 May 2026 12:43:31 +0000
Message-ID: <525946.patch.5ad31e6b0be2@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/5ad31e6b0be2d0b1b59e82870bc7a35087840372
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logstash 8 does not run as root unless `allow_superuser` is set.

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/logging/logstash.nix   | 37 ++++++++++++++++++-
 nixos/tests/elk.nix                           |  5 ---
 3 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8bcd2c96602e..e6b882ed1c15 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -642,6 +642,8 @@
 
 - `elasticsearch`, `logstash`, `auditbeat`, `filebeat`, `heartbeat`, `metricbeat` and `packetbeat` have been updated from 7.17 to 8.19. The `ingest-attachment`, `repository-s3` and `repository-gcs` plugins are now part of Elasticsearch, so their `elasticsearchPlugins` attributes have been removed.
 
+- `services.logstash` now runs as the `logstash` user instead of root. To use a different user, set `services.logstash.user` and `services.logstash.group`.
+
 - `services.journalbeat` has been removed, as journalbeat is not available in 8.x. Use the journald input of `services.filebeat` instead.
 
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 1bf3e6f81eaa..6f91ddbe6618 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -84,6 +84,22 @@ in
         '';
       };
 
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "logstash";
+        description = ''
+          User under which logstash runs. The module creates the user only if this is `"logstash"`.
+        '';
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "logstash";
+        description = ''
+          Group under which logstash runs. The module creates the group only if this is `"logstash"`.
+        '';
+      };
+
       logLevel = lib.mkOption {
         type = lib.types.enum [
           "debug"
@@ -185,12 +201,31 @@ in
   ###### implementation
 
   config = lib.mkIf cfg.enable {
+    users.users = lib.mkIf (cfg.user == "logstash") {
+      logstash = {
+        isSystemUser = true;
+        inherit (cfg) group;
+        home = cfg.dataDir;
+      };
+    };
+    users.groups = lib.mkIf (cfg.group == "logstash") { logstash = { }; };
+
+    systemd.tmpfiles.settings.logstash.${cfg.dataDir} = {
+      d = {
+        inherit (cfg) user group;
+        mode = "0700";
+      };
+      # Earlier versions of this module ran logstash as root.
+      Z = { inherit (cfg) user group; };
+    };
+
     systemd.services.logstash = {
       description = "Logstash Daemon";
       wantedBy = [ "multi-user.target" ];
       path = [ pkgs.bash ];
       serviceConfig = {
-        ExecStartPre = ''${pkgs.coreutils}/bin/mkdir -p "${cfg.dataDir}" ; ${pkgs.coreutils}/bin/chmod 700 "${cfg.dataDir}"'';
+        User = cfg.user;
+        Group = cfg.group;
         ExecStart = lib.concatStringsSep " " (
           lib.filter (s: lib.stringLength s != 0) [
             "${cfg.package}/bin/logstash"
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index 12307cf75d9e..5ecdefe37a41 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -115,11 +115,6 @@ let
               logstash = {
                 enable = true;
                 package = elk.logstash;
-                # The NixOS module runs logstash as root, which logstash 8+
-                # refuses by default.
-                extraSettings = ''
-                  allow_superuser: true
-                '';
                 inputConfig = ''
                   exec { command => "echo -n flowers" interval => 1 type => "test" }
                   exec { command => "echo -n dragons" interval => 1 type => "test" }
