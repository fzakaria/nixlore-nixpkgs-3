From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Sun, 12 Aug 2018 07:37:52 +0000
Message-ID: <44926.patch.8385e74e487c@nixpkgs.nixlore.dev>
In-Reply-To: <44926@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926/commits/8385e74e487cb55d5cd8b4cd8d75672e48b3b941
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/display-managers/lightdm-greeters/enso-os.nix       | 6 ------
 .../services/x11/display-managers/lightdm-greeters/gtk.nix  | 2 +-
 .../services/x11/display-managers/lightdm-greeters/mini.nix | 2 --
 nixos/modules/services/x11/display-managers/lightdm.nix     | 3 ---
 4 files changed, 1 insertion(+), 12 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
index 7c794b1ba175..540bb04f423f 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
@@ -148,12 +148,6 @@ in {
         package = wrappedEnsoGreeter;
         name = "lightdm-enso-os-greeter";
       };
-
-      greeters = {
-        gtk = {
-          enable = mkDefault false;
-        };
-      };
     };
   };
 }
diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index d1ee076e9185..9ea2bebffffd 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -150,7 +150,7 @@ in
 
   config = mkIf (ldmcfg.enable && cfg.enable) {
 
-    services.xserver.displayManager.lightdm.greeter = mkDefault {
+    services.xserver.displayManager.lightdm.greeter = mkOptionDefault {
       package = wrappedGtkGreeter;
       name = "lightdm-gtk-greeter";
     };
diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix
index ba8151a60f20..483562d1ecdc 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix
@@ -87,8 +87,6 @@ in
 
   config = mkIf (ldmcfg.enable && cfg.enable) {
 
-    services.xserver.displayManager.lightdm.greeters.gtk.enable = false;
-
     services.xserver.displayManager.lightdm.greeter = mkDefault {
       package = xgreeters;
       name = "lightdm-mini-greeter";
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index e1688c451045..d4eda99394c1 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -74,9 +74,6 @@ let
   defaultSessionName = dmDefault + optionalString (wmDefault != "none") ("+" + wmDefault);
 in
 {
-  # Note: the order in which lightdm greeter modules are imported
-  # here determines the default: later modules (if enable) are
-  # preferred.
   imports = [
     ./lightdm-greeters/gtk.nix
     ./lightdm-greeters/mini.nix
