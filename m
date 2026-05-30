From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/journalbeat: remove
Date: Sat, 30 May 2026 12:43:29 +0000
Message-ID: <525946.patch.15d41dddc72d@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/15d41dddc72d4ec73247d63f9404b7f71c91b94f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Journalbeat is not available in 8.x.

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../modules/services/logging/journalbeat.nix  | 93 ++-----------------
 2 files changed, 8 insertions(+), 87 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b13b33c3a9c5..8bcd2c96602e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -642,6 +642,8 @@
 
 - `elasticsearch`, `logstash`, `auditbeat`, `filebeat`, `heartbeat`, `metricbeat` and `packetbeat` have been updated from 7.17 to 8.19. The `ingest-attachment`, `repository-s3` and `repository-gcs` plugins are now part of Elasticsearch, so their `elasticsearchPlugins` attributes have been removed.
 
+- `services.journalbeat` has been removed, as journalbeat is not available in 8.x. Use the journald input of `services.filebeat` instead.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/logging/journalbeat.nix b/nixos/modules/services/logging/journalbeat.nix
index acd178234ab7..5fccbd30de77 100644
--- a/nixos/modules/services/logging/journalbeat.nix
+++ b/nixos/modules/services/logging/journalbeat.nix
@@ -1,89 +1,8 @@
+{ lib, ... }:
 {
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.journalbeat;
-
-  journalbeatYml = pkgs.writeText "journalbeat.yml" ''
-    name: ${cfg.name}
-    tags: ${builtins.toJSON cfg.tags}
-
-    ${cfg.extraConfig}
-  '';
-
-in
-{
-  options = {
-
-    services.journalbeat = {
-
-      enable = lib.mkEnableOption "journalbeat";
-
-      package = lib.mkPackageOption pkgs "journalbeat" { };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "journalbeat";
-        description = "Name of the beat";
-      };
-
-      tags = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        default = [ ];
-        description = "Tags to place on the shipped log messages";
-      };
-
-      stateDir = lib.mkOption {
-        type = lib.types.str;
-        default = "journalbeat";
-        description = ''
-          Directory below `/var/lib/` to store journalbeat's
-          own logs and other data. This directory will be created automatically
-          using systemd's StateDirectory mechanism.
-        '';
-      };
-
-      extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = "Any other configuration options you want to add";
-      };
-
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    assertions = [
-      {
-        assertion = !lib.hasPrefix "/" cfg.stateDir;
-        message =
-          "The option services.journalbeat.stateDir shouldn't be an absolute directory."
-          + " It should be a directory relative to /var/lib/.";
-      }
-    ];
-
-    systemd.services.journalbeat = {
-      description = "Journalbeat log shipper";
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "elasticsearch.service" ];
-      after = [ "elasticsearch.service" ];
-      serviceConfig = {
-        StateDirectory = cfg.stateDir;
-        ExecStartPre = [
-          "${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.stateDir}/data"
-          "${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.stateDir}/logs"
-        ];
-        ExecStart = ''
-          ${cfg.package}/bin/journalbeat \
-            -c ${journalbeatYml} \
-            -path.data /var/lib/${cfg.stateDir}/data \
-            -path.logs /var/lib/${cfg.stateDir}/logs'';
-        Restart = "always";
-      };
-    };
-  };
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "journalbeat" "enable" ]
+      "'services.journalbeat' has been removed; journalbeat was deprecated upstream in 7.15 and removed in 8.0. Use 'services.filebeat' with the journald input instead."
+    )
+  ];
 }
