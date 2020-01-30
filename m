From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/restic: use optionalString/optionalAttrs where possible
Date: Thu, 30 Jan 2020 17:10:45 +0000
Message-ID: <78886.patch.4fa2d4b5c3c8@nixpkgs.nixlore.dev>
In-Reply-To: <78886@nixpkgs.nixlore.dev>
References: <78886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78886/commits/4fa2d4b5c3c8ea65d6b9c5c7d19a3c296714855e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 41 +++++++++---------------
 1 file changed, 15 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 4d35ed447f55..e1dccbba7632 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -163,37 +163,19 @@ in
           extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
           resticCmd = "${pkgs.restic}/bin/restic${extraOptions}";
           filesFromTmpFile = "/run/restic-backups-${name}/includes";
-          preStartInit = if backup.initialize
-                         then "${resticCmd} snapshots || ${resticCmd} init"
-                         else "";
-          dynamicFilesFromScript = pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom;
-          preStartFiles = if backup.dynamicFilesFrom != null
-                          then "${dynamicFilesFromScript} > ${filesFromTmpFile}"
-                          else "";
-          preStartAttr = if (backup.initialize || backup.dynamicFilesFrom != null)
-                         then {
-                           preStart = ''
-                             ${preStartInit}
-                             ${preStartFiles}
-                           '';
-                         }
-                         else {};
           backupPaths = if (backup.dynamicFilesFrom == null)
                         then concatStringsSep " " backup.paths
                         else "--files-from ${filesFromTmpFile}";
-          pruneCmd = if (builtins.length backup.pruneOpts > 0)
-                     then [ ( resticCmd + " forget --prune " +
-                              (concatStringsSep " " backup.pruneOpts) )
-                            ( resticCmd + " check" ) ]
-                     else [];
+          pruneCmd = optional (builtins.length backup.pruneOpts > 0) [
+            ( resticCmd + " forget --prune " + (concatStringsSep " " backup.pruneOpts) )
+            ( resticCmd + " check" )
+          ];
         in nameValuePair "restic-backups-${name}" ({
           environment = {
             RESTIC_PASSWORD_FILE = backup.passwordFile;
             RESTIC_REPOSITORY = backup.repository;
           };
-          path = with pkgs; [
-            openssh
-          ];
+          path = [ pkgs.openssh ];
           restartIfChanged = false;
           serviceConfig = {
             Type = "oneshot";
@@ -203,9 +185,16 @@ in
           } // optionalAttrs (backup.s3CredentialsFile != null) {
             EnvironmentFile = backup.s3CredentialsFile;
           };
-        }
-        // preStartAttr
-        // optionalAttrs (backup.dynamicFilesFrom != null) {
+        } // optionalAttrs (backup.initialize || backup.dynamicFilesFrom != null) {
+          preStart = ''
+            ${optionalString (backup.initialize) ''
+              ${resticCmd} snapshots || ${resticCmd} init
+            ''}
+            ${optionalString (backup.dynamicFilesFrom != null) ''
+              ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} > ${filesFromTmpFile}
+            ''}
+          '';
+        } // optionalAttrs (backup.dynamicFilesFrom != null) {
           postStart = ''
             rm ${filesFromTmpFile}
           '';
