From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weiter
Date: Sun, 20 Jan 2019 18:10:55 +0000
Message-ID: <54381.patch.136a65dcb302@nixpkgs.nixlore.dev>
In-Reply-To: <54381@nixpkgs.nixlore.dev>
References: <54381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54381/commits/136a65dcb302595341b0b9f71e67ea2cf1437677
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/acts.nix | 67 ++++++++++++++++++++++++--
 1 file changed, 64 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/acts.nix b/nixos/modules/services/backup/acts.nix
index 9aff0d68700d..cd46184754b2 100644
--- a/nixos/modules/services/backup/acts.nix
+++ b/nixos/modules/services/backup/acts.nix
@@ -2,11 +2,64 @@
 
 let
   cfg = config.services.acts;
+  cfgFile = pkgs.writeText "acts.conf" ''
+    #!/bin/sh
+    backuptargets="${concatStringsSep " " cfg.backupTargets}"
+
+    # tarsnap
+    # What command to call for 'tarsnap'.
+    # Default: tarsnap
+    tarsnap="nice -n19 ionice -c3 tarsnap"
+
+    # tarsnapbackupoptions
+    # What options to use when backing up.
+    # e.g.: --one-file-system --humanize-numbers
+    # Note: this variable will be expanded by /bin/sh.
+    # Default: unset
+    tarsnapbackupoptions="--one-file-system --humanize-numbers"
+
+    # verbose
+    # Log verbosity. Output is written to stderr.
+    # -1 silent. 0=normal. 1=verbose. 2=debug.
+    # Default: 0
+    verbose=1
+
+    # hostname
+    # The machine name prefixed to created archives.
+    # Default: $(hostname -s)
+    #hostname=$(hostname)
+
+    # uselocaltime
+    # Use local time instead of UTC for the archive date and timestamps.
+    # Default: 0 (i.e. use UTC)
+    #uselocaltime=1
+
+    # prebackupscript
+    # This script is run before backups are created. Make sure it's executable.
+    # Default: unset
+    #prebackupscript=/root/acts-pre.sh
+
+    # postbackupscript
+    # This script is run after acts is otherwise finished. Make sure it's executable.
+    # Default: unset
+    #postbackupscript=/root/acts-post.sh
+
+    # syslog
+    # If set, log output will be written to syslog with the given facility.
+    # eg, user, local0, ...
+    # Default: unset
+    #syslog=user
+
+    # lockfile
+    # Where acts should write its lockfile.
+    # Default: /var/run/acts
+    #lockfile=/tmp/acts
+  '';
   pkg = pkgs.acts;
   user = "acts";
   group = "acts";
 
-  inherit (lib) mkEnableOption mkIf mkOption types;
+  inherit (lib) concatStringsSep mkEnableOption mkIf mkOption types;
 in
   {
     # interface
@@ -14,6 +67,14 @@ in
       services.acts = {
         enable = mkEnableOption "acts";
 
+        backupTargets = mkOption {
+          type = types.listOf types.str;
+          example = [ "var" "etc" "home" "root" ];
+          description = ''
+            Space-separated list of directories to backup, relative to /.
+          '';
+        };
+
         calendar = mkOption {
           type = types.str;
           default = "daily";
@@ -25,12 +86,12 @@ in
     };
 
     # implementation
-    config = {
+    config = mkIf cfg.enable {
       systemd.services.acts = {
         description= "acts tarsnap backup service";
         serviceConfig = {
           Type = "simple";
-          ExecStart = "${pkg}/bin/acts";
+          ExecStart = "${pkg}/bin/acts ${cfgFile}";
         };
       };
 
