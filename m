From: "Kamalei Zestri" <38802353+KamaleiZestri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add user and group creation
Date: Fri, 01 Jan 2027 23:41:25 +0000
Message-ID: <610358.patch.c575cdb62ca9@nixpkgs.nixlore.dev>
In-Reply-To: <610358@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358/commits/c575cdb62ca9bac0a374928bcff1c07def2c6e9c
X-GitHub-Login: KamaleiZestri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/shoko.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index f32c2f248a74..3881dc650451 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -35,6 +35,11 @@ in
         default = "shoko";
         description = "User account under which Shoko runs.";
       };
+      group = mkOption {
+        type = types.str;
+        default = "shoko";
+        description = "Group under which Shoko runs.";
+      };
       webui = mkPackageOption pkgs "shoko-webui" { nullable = true; };
       plugins = mkOption {
         type = types.listOf types.package;
@@ -85,8 +90,8 @@ in
       serviceConfig = {
         Type = "simple";
 
-        DynamicUser = true;
         User = cfg.user;
+        Group = cfg.group;
         StateDirectory = "shoko";
         StateDirectoryMode = 750;
 
@@ -94,6 +99,17 @@ in
         Restart = "on-failure";
       };
     };
+
+    users.users = mkIf (cfg.user == "shoko") {
+      shoko = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "shoko") {
+      shoko = { };
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ nanoyaki ];
