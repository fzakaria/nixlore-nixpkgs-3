From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: add dump.extraArgs
Date: Wed, 16 Dec 2026 01:49:45 +0000
Message-ID: <603026.patch.bc9e8bdd325b@nixpkgs.nixlore.dev>
In-Reply-To: <603026@nixpkgs.nixlore.dev>
References: <603026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603026/commits/bc9e8bdd325b730e168c7e1507a25ab0422733aa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/services/misc/forgejo.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 5252b16d6099..1c30c0ff623e 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -3,6 +3,7 @@
   lib,
   options,
   pkgs,
+  utils,
   ...
 }:
 
@@ -286,6 +287,16 @@ in
           example = "forgejo-dump";
         };
 
+        extraArgs = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          example = [
+            "--skip-lfs-data"
+            "--skip-attachment-data"
+          ];
+          description = "Extra arguments passed to {command}`forgejo dump`.";
+        };
+
         age = mkOption {
           type = types.str;
           default = "4w";
@@ -826,7 +837,8 @@ in
         User = cfg.user;
         ExecStart =
           "${exe} dump --type ${cfg.dump.type}"
-          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}";
+          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}"
+          + optionalString (cfg.dump.extraArgs != [ ]) " ${utils.escapeSystemdExecArgs cfg.dump.extraArgs}";
         WorkingDirectory = cfg.dump.backupDir;
       };
     };
