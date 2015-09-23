From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redshift: build user service file
Date: Wed, 23 Sep 2015 11:54:00 +0000
Message-ID: <10018.patch.d167f95c63b4@nixpkgs.nixlore.dev>
In-Reply-To: <10018@nixpkgs.nixlore.dev>
References: <10018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10018/commits/d167f95c63b4e893e2ec93a6343c8d2180a395d3
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/redshift.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index ffae22d2d670..069dd0c1f0a3 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -88,11 +88,9 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    systemd.services.redshift = {
+  config = 
+    let redshift = {
       description = "Redshift colour temperature adjuster";
-      requires = [ "display-manager.service" ];
-      after = [ "display-manager.service" ];
       wantedBy = [ "graphical.target" ];
       serviceConfig.ExecStart = ''
         ${cfg.package}/bin/redshift \
@@ -104,6 +102,15 @@ in {
       environment = { DISPLAY = ":0"; };
       serviceConfig.Restart = "always";
     };
-  };
+    in mkMerge [
+      (mkIf cfg.enable {
+        # user systemd doesn’t know display-manager.service
+        systemd.services.redshift = redshift // {
+            requires = [ "display-manager.service" ];
+            after = [ "display-manager.service" ];
+          };
+      })
+      { systemd.user.services.redshift = redshift; }
+    ];
 
 }
