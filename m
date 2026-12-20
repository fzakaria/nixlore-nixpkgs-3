From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/immich: introduce option to include FUTO backups related packages
Date: Sun, 20 Dec 2026 02:00:35 +0000
Message-ID: <604904.patch.21d20619ce7d@nixpkgs.nixlore.dev>
In-Reply-To: <604904@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904/commits/21d20619ce7d6d5cf9fe6379a30073221d606833
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 67d0be54b965..e3a6277038d6 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -196,6 +196,10 @@ in
       description = "The group immich should run as.";
     };
 
+    futo-backups = {
+      enable = mkEnableOption "Include FUTO Backups-required packages";
+    };
+
     settings = mkOption {
       default = null;
       description = ''
@@ -463,7 +467,18 @@ in
         # gzip and pg_dumpall are used by the backup service
         pkgs.gzip
         cfg.database.package
-      ];
+      ]
+      ++ (
+        if cfg.futo-backups.enable then
+          [
+            pkgs.futo-restic
+            pkgs.futo-restic-proxy
+          ]
+        else
+          [
+            pkgs.restic
+          ]
+      );
 
       preStart = mkIf (cfg.settings != null) secretsReplacement.script;
 
