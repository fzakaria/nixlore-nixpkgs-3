From: "Unai Zalakain" <unai@gisa-elkartea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow the user to set Transmission's home, download, incomplete and settings dirs
Date: Tue, 29 Sep 2015 22:24:07 +0000
Message-ID: <10144.patch.33d8f54dc06f@nixpkgs.nixlore.dev>
In-Reply-To: <10144@nixpkgs.nixlore.dev>
References: <10144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10144/commits/33d8f54dc06f72598990163fdff63fb9f106cf17
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/torrent/transmission.nix | 41 ++++++++++++++-----
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index cf548bc696ca..9939eb45ada6 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -6,11 +6,6 @@ let
   cfg = config.services.transmission;
   apparmor = config.security.apparmor.enable;
 
-  homeDir = "/var/lib/transmission";
-  downloadDir = "${homeDir}/Downloads";
-  incompleteDir = "${homeDir}/.incomplete";
-  
-  settingsDir = "${homeDir}/.config/transmission-daemon";
   settingsFile = pkgs.writeText "settings.json" (builtins.toJSON fullSettings);
 
   # Strings must be quoted, ints and bools must not (for settings.json).
@@ -35,17 +30,41 @@ in
           Transmission daemon can be controlled via the RPC interface using
           transmission-remote or the WebUI (http://localhost:9091/ by default).
 
-          Torrents are downloaded to ${homeDir}/Downloads/ by default and are
+          Torrents are downloaded to ${cfg.homeDir}/Downloads/ by default and are
           accessible to users in the "transmission" group.
         '';
       };
 
+      homeDir = mkOption {
+        description = "Transmission home directory.";
+        default = "/var/lib/transmission";
+        type = types.path;
+      }
+
+      downloadDir = mkOption {
+        description = "Directory for downloaded torrents.";
+        default = "${cfg.homeDir}/Downloads";
+        type = types.path;
+      }
+
+      incompleteDir = mkOption {
+        description = "Directory for incomplete torrent downloads.";
+        default = "${cfg.homeDir}/.incomplete";
+        type = types.path;
+      }
+
+      settingsDir = mkOption {
+        description = "Directory for Transmission's settings.";
+        default = "${cfg.homeDir}/.config/transmission-daemon";
+        type = types.path;
+      }
+
       settings = mkOption {
         type = types.attrs;
         default =
           {
-            download-dir = downloadDir;
-            incomplete-dir = incompleteDir;
+            download-dir = ${cfg.downloadDir};
+            incomplete-dir = ${cfg.incompleteDir};
             incomplete-dir-enabled = true;
           };
         example =
@@ -83,7 +102,7 @@ in
       # 1) Only the "transmission" user and group have access to torrents.
       # 2) Optionally update/force specific fields into the configuration file.
       serviceConfig.ExecStartPre = ''
-          ${pkgs.stdenv.shell} -c "chmod 770 ${homeDir} && mkdir -p ${settingsDir} ${downloadDir} ${incompleteDir} && rm -f ${settingsDir}/settings.json && cp -f ${settingsFile} ${settingsDir}/settings.json"
+          ${pkgs.stdenv.shell} -c "chmod 770 ${cfg.homeDir} && mkdir -p ${cfg.settingsDir} ${cfg.downloadDir} ${cfg.incompleteDir} && rm -f ${cfg.settingsDir}/settings.json && cp -f ${settingsFile} ${cfg.settingsDir}/settings.json"
       '';
       serviceConfig.ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --port ${toString config.services.transmission.port}";
       serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
@@ -100,7 +119,7 @@ in
       group = "transmission";
       uid = config.ids.uids.transmission;
       description = "Transmission BitTorrent user";
-      home = homeDir;
+      home = cfg.homeDir;
       createHome = true;
     };
 
@@ -130,7 +149,7 @@ in
 
           ${pkgs.transmission}/share/transmission/** r,
 
-          owner ${settingsDir}/** rw,
+          owner ${cfg.settingsDir}/** rw,
 
           ${fullSettings.download-dir}/** rw,
           ${optionalString fullSettings.incomplete-dir-enabled ''
