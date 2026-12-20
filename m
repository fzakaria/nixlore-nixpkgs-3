From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/immich: introduce option to include FUTO backups related packages
Date: Sun, 20 Dec 2026 02:00:35 +0000
Message-ID: <604904.patch.8639c5765edb@nixpkgs.nixlore.dev>
In-Reply-To: <604904@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904/commits/8639c5765edb3da6117f9ed558a3d353948b761c
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 67d0be54b965..1c8b8440f0b9 100644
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
@@ -463,6 +467,9 @@ in
         # gzip and pg_dumpall are used by the backup service
         pkgs.gzip
         cfg.database.package
+      ] ++ lib.optionals cfg.futo-backups.enable [
+        pkgs.futo-restic
+        pkgs.futo-restic-proxy
       ];
 
       preStart = mkIf (cfg.settings != null) secretsReplacement.script;
