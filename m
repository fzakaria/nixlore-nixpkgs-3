From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: remove `services.forgejo.dump` option
Date: Tue, 29 Dec 2026 16:51:14 +0000
Message-ID: <609009.patch.0adb9b07e80a@nixpkgs.nixlore.dev>
In-Reply-To: <609009@nixpkgs.nixlore.dev>
References: <609009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609009/commits/0adb9b07e80af463e7ae35634f19f1fa86fb4110
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  3 +
 nixos/modules/services/misc/forgejo.nix       | 95 +------------------
 nixos/tests/forgejo.nix                       | 17 ----
 3 files changed, 7 insertions(+), 108 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 154e9057eb7f..23aea99b92e7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -68,6 +68,9 @@
 
 - `services.redshift` has been renamed to `services.gammastep`; `services.redshift` remains as an alias but will use `pkgs.gammastep` instead.
 
+- `services.forgejo.dump` has been removed because the implementation is inefficient, flawed, and upstream is in the progress of removing it.
+  See <https://wiki.nixos.org/wiki/Forgejo> and <https://forgejo.org/docs/latest/admin/setup/backup/> for more information and alternatives.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 5252b16d6099..d4a309676641 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -115,6 +115,10 @@ in
     (mkRemovedOptionModule [ "services" "forgejo" "ssh" "enable" ]
       "services.forgejo.ssh.enable has been migrated into freeform setting services.forgejo.settings.server.DISABLE_SSH. Keep in mind that the setting is inverted"
     )
+    (mkRemovedOptionModule [ "services" "forgejo" "dump" ] ''
+      services.forgejo.dump has been removed because the implementation is inefficient, flawed, and upstream is in the progress of removing it.
+      See https://wiki.nixos.org/wiki/Forgejo and https://forgejo.org/docs/latest/admin/setup/backup/ for more information and alternatives.
+    '')
   ];
 
   options = {
@@ -241,65 +245,6 @@ in
         };
       };
 
-      dump = {
-        enable = mkEnableOption "periodic dumps via the [built-in {command}`dump` command](https://forgejo.org/docs/latest/admin/command-line/#dump)";
-
-        interval = mkOption {
-          type = types.str;
-          default = "04:31";
-          example = "hourly";
-          description = ''
-            Run a Forgejo dump at this interval. Runs by default at 04:31 every day.
-
-            The format is described in
-            {manpage}`systemd.time(7)`.
-          '';
-        };
-
-        backupDir = mkOption {
-          type = types.str;
-          default = "${cfg.stateDir}/dump";
-          defaultText = literalExpression ''"''${config.${opt.stateDir}}/dump"'';
-          description = "Path to the directory where the dump archives will be stored.";
-        };
-
-        type = mkOption {
-          type = types.enum [
-            "zip"
-            "tar"
-            "tar.sz"
-            "tar.gz"
-            "tar.xz"
-            "tar.bz2"
-            "tar.br"
-            "tar.lz4"
-            "tar.zst"
-          ];
-          default = "zip";
-          description = "Archive format used to store the dump file.";
-        };
-
-        file = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = "Filename to be used for the dump. If `null` a default name is chosen by forgejo.";
-          example = "forgejo-dump";
-        };
-
-        age = mkOption {
-          type = types.str;
-          default = "4w";
-          example = "5d";
-          description = ''
-            Age of backup used to decide what files to delete when cleaning.
-            If a file or directory is older than the current time minus the age field, it is deleted.
-
-            The format is described in
-            {manpage}`tmpfiles.d(5)`.
-          '';
-        };
-      };
-
       lfs = {
         enable = mkOption {
           type = types.bool;
@@ -598,8 +543,6 @@ in
     };
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.dump.backupDir}' 0750 ${cfg.user} ${cfg.group} ${cfg.dump.age} -"
-      "z '${cfg.dump.backupDir}' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.repositoryRoot}' 0750 ${cfg.user} ${cfg.group} - -"
       "z '${cfg.repositoryRoot}' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
@@ -737,7 +680,6 @@ in
         # Access write directories
         ReadWritePaths = [
           cfg.customDir
-          cfg.dump.backupDir
           cfg.repositoryRoot
           cfg.stateDir
           cfg.lfs.contentDir
@@ -808,35 +750,6 @@ in
     users.groups = mkIf (cfg.group == "forgejo") {
       forgejo = { };
     };
-
-    systemd.services.forgejo-dump = mkIf cfg.dump.enable {
-      description = "forgejo dump";
-      after = [ "forgejo.service" ];
-      path = [ cfg.package ];
-
-      environment = {
-        USER = cfg.user;
-        HOME = cfg.stateDir;
-        FORGEJO_WORK_DIR = cfg.stateDir;
-        FORGEJO_CUSTOM = cfg.customDir;
-      };
-
-      serviceConfig = {
-        Type = "oneshot";
-        User = cfg.user;
-        ExecStart =
-          "${exe} dump --type ${cfg.dump.type}"
-          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}";
-        WorkingDirectory = cfg.dump.backupDir;
-      };
-    };
-
-    systemd.timers.forgejo-dump = mkIf cfg.dump.enable {
-      description = "Forgejo dump timer";
-      partOf = [ "forgejo-dump.service" ];
-      wantedBy = [ "timers.target" ];
-      timerConfig.OnCalendar = cfg.dump.interval;
-    };
   };
 
   meta.doc = ./forgejo.md;
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index f941a5232a53..f688e5c492f1 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -99,14 +99,6 @@ let
                 }
               );
             };
-            specialisation.dump = {
-              inheritParentConfig = true;
-              configuration.services.forgejo.dump = {
-                enable = true;
-                type = "tar.zst";
-                file = "dump.tar.zst";
-              };
-            };
           };
         client =
           { ... }:
@@ -132,9 +124,6 @@ let
         let
           inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
           serverSystem = nodes.server.system.build.toplevel;
-          dumpFile =
-            with nodes.server.specialisation.dump.configuration.services.forgejo.dump;
-            "${backupDir}/${file}";
           remoteUri = "forgejo@server:test/repo";
           remoteUriCheckoutAction = "forgejo@server:test/checkout";
 
@@ -286,12 +275,6 @@ let
 
               with server.nested("Waiting for the workflow run to be successful"):
                   retry(poll_workflow_action_status, 180)
-
-          with subtest("Testing backup service"):
-              server.succeed("${serverSystem}/specialisation/dump/bin/switch-to-configuration test")
-              server.systemctl("start forgejo-dump")
-              assert "Zstandard compressed data" in server.succeed("file ${dumpFile}")
-              server.copy_from_machine("${dumpFile}")
         '';
     };
 in
