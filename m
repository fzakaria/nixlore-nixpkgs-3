From: "Dmitriy Volkov" <wldhx@wldhx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/airsonic: Fix user configuration
Date: Fri, 06 Sep 2019 18:10:56 +0000
Message-ID: <68219.patch.b88f807e5405@nixpkgs.nixlore.dev>
In-Reply-To: <68219@nixpkgs.nixlore.dev>
References: <68219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68219/commits/b88f807e540514cc10f434f4c82037bec35c09ce
X-GitHub-Login: wldhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/airsonic.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
index f449ccaa8d2c..601fc5e2d68a 100644
--- a/nixos/modules/services/misc/airsonic.nix
+++ b/nixos/modules/services/misc/airsonic.nix
@@ -131,7 +131,7 @@ in {
           -jar ${pkgs.airsonic}/webapps/airsonic.war
         '';
         Restart = "always";
-        User = "airsonic";
+        User = cfg.user;
         UMask = "0022";
       };
     };
@@ -143,11 +143,12 @@ in {
       };
     };
 
-    users.users.airsonic = {
-      description = "Airsonic service user";
-      name = cfg.user;
-      home = cfg.home;
-      createHome = true;
+    users.users = optionalAttrs (cfg.user == "airsonic") {
+      airsonic = {
+        description = "Airsonic service user";
+        home = cfg.home;
+        createHome = true;
+      };
     };
   };
 }
