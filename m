From: "Kamalei Zestri" <38802353+KamaleiZestri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shoko: Specify service user
Date: Fri, 01 Jan 2027 23:41:24 +0000
Message-ID: <610358.patch.1387f8c083b5@nixpkgs.nixlore.dev>
In-Reply-To: <610358@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358/commits/1387f8c083b5cf64b9950d85ca78d520a254e66d
X-GitHub-Login: KamaleiZestri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit c575cdb62ca9bac0a374928bcff1c07def2c6e9c
Author: Kamalei Zestri <38802353+KamaleiZestri@users.noreply.github.com>
Date:   Sat Jan 2 01:14:21 2027 -0600

    add user and group creation

commit 8a6b873a8e967302049803d9b53e36cb4b6875b0
Author: Kamalei Zestri <38802353+KamaleiZestri@users.noreply.github.com>
Date:   Fri Jan 1 18:27:00 2027 -0600

    shoko: Specify service user

    commit 03423793f3cc8d19897a35eb796b5da5f8aa96d1
    Author: Kamalei Zestri
<38802353+KamaleiZestri@users.noreply.github.com>
    Date:   Fri Jan 1 18:01:00 2027 -0600

        leave dynamicuser

    commit 1a7f6910eab2dfa4511f24ab956ab3418d81ac89
    Author: Kamalei Zestri
<38802353+KamaleiZestri@users.noreply.github.com>
    Date:   Fri Jan 1 15:53:12 2027 -0600

        make user specified
---
 nixos/modules/services/misc/shoko.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 9b41d45ca9c1..3881dc650451 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -30,6 +30,16 @@ in
       enable = mkEnableOption "Shoko";
 
       package = mkPackageOption pkgs "shoko" { };
+      user = mkOption {
+        type = types.str;
+        default = "shoko";
+        description = "User account under which Shoko runs.";
+      };
+      group = mkOption {
+        type = types.str;
+        default = "shoko";
+        description = "Group under which Shoko runs.";
+      };
       webui = mkPackageOption pkgs "shoko-webui" { nullable = true; };
       plugins = mkOption {
         type = types.listOf types.package;
@@ -80,7 +90,8 @@ in
       serviceConfig = {
         Type = "simple";
 
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
         StateDirectory = "shoko";
         StateDirectoryMode = 750;
 
@@ -88,6 +99,17 @@ in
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
