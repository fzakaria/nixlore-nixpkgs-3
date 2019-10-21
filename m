From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: auto-enable preferred display managers for DE's
Date: Mon, 21 Oct 2019 08:43:50 +0000
Message-ID: <71515.patch.e05acd343ecb@nixpkgs.nixlore.dev>
In-Reply-To: <71515@nixpkgs.nixlore.dev>
References: <71515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71515/commits/e05acd343ecbf33213d0f151ea0ae80da3723c3d
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Gnome 3 is enabled we should use GDM over lightdm,
and similarly for Plasma5 we should be using SDDM.
This doesn't change the default of lightdm, however
if someone were to enable multiple desktops the previous rules
for Gnome and Plasma don't apply, and lightdm is used.
---
 nixos/modules/services/x11/xserver.nix | 41 ++++++++++++++++++++------
 1 file changed, 32 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index a8406544a72f..4696f232b776 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -139,7 +139,35 @@ let
         echo 'EndSection' >> $out
 
         echo "$config" >> $out
-      ''; # */
+      '';
+
+  multipleDesktopManagersEnabled = let
+    cleanedDesktopManagers = filterAttrs
+      (n: v: hasAttrByPath ["enable"] v)
+      cfg.desktopManager;
+
+    desktopManagerEnabledValues = forEach
+      (attrNames cleanedDesktopManagers)
+      (x: cleanedDesktopManagers.${x}.enable);
+  in (count (x: x == true) desktopManagerEnabledValues) > 1;
+
+  displayManagerEnabled = let
+    displayManagerEnabledValues = with cfg.displayManager; [
+      auto.enable
+      gdm.enable
+      sddm.enable
+      slim.enable
+      xpra.enable
+      startx.enable
+      lightdm.enable
+    ];
+  in (count (x: x == true) displayManagerEnabledValues) > 0;
+
+  defaultDisplayManager =
+    if displayManagerEnabled then null
+    else if cfg.desktopManager.gnome3.enable == true && !(multipleDesktopManagersEnabled) then "gdm"
+    else if cfg.desktopManager.plasma5.enable == true && !(multipleDesktopManagersEnabled) then "sddm"
+    else "lightdm";
 
 in
 
@@ -552,14 +580,9 @@ in
 
   config = mkIf cfg.enable {
 
-    services.xserver.displayManager.lightdm.enable =
-      let dmconf = cfg.displayManager;
-          default = !( dmconf.auto.enable
-                    || dmconf.gdm.enable
-                    || dmconf.sddm.enable
-                    || dmconf.slim.enable
-                    || dmconf.xpra.enable );
-      in mkIf (default) true;
+    services.xserver.displayManager.gdm.enable = mkIf (defaultDisplayManager == "gdm") true;
+    services.xserver.displayManager.lightdm.enable = mkIf (defaultDisplayManager == "lightdm") true;
+    services.xserver.displayManager.sddm.enable = mkIf (defaultDisplayManager == "sddm") true;
 
     hardware.opengl.enable = mkDefault true;
 
