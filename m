From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] Allow anonymous grafana users to have any role
Date: Thu, 25 Jun 2015 03:51:00 +0000
Message-ID: <8495.patch.5d8f42c8646a@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/5d8f42c8646a7fd089f24a3d5fbaba3abfc4b4b4
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 26b91cf9eef0..528e4f0a49f8 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -83,7 +83,7 @@ let
     ; specify organization name that should be used for unauthenticated users
     org_name = Main Org.
     ; specify role for unauthenticated users
-    org_role = Viewer
+    org_role = ${cfg.auth.anonymous.role}
 
     [log]
     ; Either "console", "file", default is "console"
@@ -243,6 +243,12 @@ in {
         default = false;
         type = types.bool;
       };
+
+      role = mkOption {
+        description = "The role of anonymous users";
+        default = "Viewer";
+        type = types.enum ["Viewer" "Editor" "Admin"];
+      };
     };
   };
 
