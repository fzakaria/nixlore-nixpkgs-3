From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lightdm-gtk-greeter: do not install unnecessary configuration file
Date: Sun, 12 Aug 2018 07:37:53 +0000
Message-ID: <44926.patch.7fe402131eb2@nixpkgs.nixlore.dev>
In-Reply-To: <44926@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926/commits/7fe402131eb207bc44aa0fad92ba1634b7eb6268
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-greeters/gtk.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 9ea2bebffffd..2a94af115baf 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -148,14 +148,19 @@ in
 
   };
 
-  config = mkIf (ldmcfg.enable && cfg.enable) {
+  config = mkMerge [
+    (mkIf (ldmcfg.enable && cfg.enable) {
 
-    services.xserver.displayManager.lightdm.greeter = mkOptionDefault {
-      package = wrappedGtkGreeter;
-      name = "lightdm-gtk-greeter";
-    };
+      services.xserver.displayManager.lightdm.greeter = mkOptionDefault {
+        package = wrappedGtkGreeter;
+        name = "lightdm-gtk-greeter";
+      };
 
-    environment.etc."lightdm/lightdm-gtk-greeter.conf".source = gtkGreeterConf;
+    })
+    (mkIf (ldmcfg.enable && cfg.enable && ldmcfg.greeter.name == "lightdm-gtk-greeter") {
 
-  };
+      environment.etc."lightdm/lightdm-gtk-greeter.conf".source = gtkGreeterConf;
+
+    })
+  ];
 }
