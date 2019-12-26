From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: Enable configuring permissions of home dir
Date: Thu, 26 Dec 2019 20:56:04 +0000
Message-ID: <76552.patch.943f7ee87f02@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552/commits/943f7ee87f0296bb798ed1c7220c04580d3c14a3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: Rename some variables with the "default" prefix.
---
 .../modules/services/torrent/transmission.nix | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index f7a88867b616..558a4b28f5cf 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -8,14 +8,19 @@ let
 
   homeDir = cfg.home;
   downloadDirPermissions = cfg.downloadDirPermissions;
-  downloadDir = "${homeDir}/Downloads";
-  incompleteDir = "${homeDir}/.incomplete";
+  homeDirPermissions = cfg.homeDirPermissions;
+  defaultDownloadDir = "${homeDir}/Downloads";
+  defaultIncompleteDir = "${homeDir}/.incomplete";
 
   settingsDir = "${homeDir}/.config/transmission-daemon";
   settingsFile = pkgs.writeText "settings.json" (builtins.toJSON fullSettings);
 
   # for users in group "transmission" to have access to torrents
-  fullSettings = { umask = 2; download-dir = downloadDir; incomplete-dir = incompleteDir; } // cfg.settings;
+  fullSettings = {
+    umask = 2;
+    download-dir = defaultDownloadDir;
+    incomplete-dir = defaultIncompleteDir;
+  } // cfg.settings;
 
   preStart = pkgs.writeScript "transmission-pre-start" ''
     #!${pkgs.runtimeShell}
@@ -23,7 +28,8 @@ let
     for DIR in "${homeDir}" "${settingsDir}" "${fullSettings.download-dir}" "${fullSettings.incomplete-dir}"; do
       mkdir -p "$DIR"
     done
-    chmod 700 "${homeDir}" "${settingsDir}"
+    chmod 700 "${settingsDir}"
+    chmod ${homeDirPermissions} "${homeDir}"
     chmod ${downloadDirPermissions} "${fullSettings.download-dir}" "${fullSettings.incomplete-dir}"
     cp -f ${settingsFile} ${settingsDir}/settings.json
   '';
@@ -40,7 +46,7 @@ in
           Transmission daemon can be controlled via the RPC interface using
           transmission-remote or the WebUI (http://localhost:9091/ by default).
 
-          Torrents are downloaded to ${downloadDir} by default and are
+          Torrents are downloaded to ${defaultDownloadDir} by default and are
           accessible to users in the "transmission" group.
         '';
       };
@@ -49,8 +55,8 @@ in
         type = types.attrs;
         default =
           {
-            download-dir = downloadDir;
-            incomplete-dir = incompleteDir;
+            download-dir = defaultDownloadDir;
+            incomplete-dir = defaultIncompleteDir;
             incomplete-dir-enabled = true;
           };
         example =
@@ -79,6 +85,15 @@ in
           They will be applied on every service start.
         '';
       };
+      homeDirPermissions = mkOption {
+        type = types.str;
+        default = "770";
+        example = "775";
+        description = ''
+          The permissions to set for home directory.
+          They will be applied on every service start.
+        '';
+      };
 
       port = mkOption {
         type = types.int;
