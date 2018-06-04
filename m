From: "Matan Shenhav" <matan@fluxcraft.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix notebookDir issues
Date: Mon, 04 Jun 2018 17:34:36 +0000
Message-ID: <41457.patch.245d51a3b3f8@nixpkgs.nixlore.dev>
In-Reply-To: <41457@nixpkgs.nixlore.dev>
References: <41457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41457/commits/245d51a3b3f81f3e580005528f4b39b3897c2c68
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/jupyter/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index 629184d33cac..192635fb9089 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -161,7 +161,16 @@ in {
           User = cfg.user;
           Group = cfg.group;
           WorkingDirectory = "~";
+          PermissionsStartOnly = true;
         };
+        
+        preStart = ''
+          if [ ! -d ${cfg.notebookDir} ]; then
+            mkdir -p ${cfg.notebookDir}
+          fi
+          chown ${cfg.user}:${cfg.group} ${cfg.notebookDir}
+        '';
+        
       };
     })
     (mkIf (cfg.enable && (cfg.group == "jupyter")) {
