From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos: select fitting defaults for displayManager and xserver.enable
Date: Wed, 09 Nov 2016 02:54:49 +0000
Message-ID: <20271.patch.210a7d95bad7@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/210a7d95bad7282f514180b5b02e3b6ab38641ef
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome3.nix   |  6 ++++++
 .../services/x11/desktop-managers/lxqt.nix     |  6 ++++++
 .../services/x11/desktop-managers/plasma5.nix  |  6 ++++++
 .../services/x11/display-managers/default.nix  | 18 +++++++++++++++++-
 nixos/modules/services/x11/xserver.nix         |  4 +---
 5 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 1ca645fc64d1..f9568f9f4a2d 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -57,6 +57,12 @@ in {
 
     services.xserver.desktopManager.gnome3 = {
 
+      preferredDisplayManager = mkOption {
+        internal = true;
+        default = "gdm";
+        description = "Sets the preferred display manager for this desktop manager.";
+      };
+
       sessionPath = mkOption {
         default = [];
         example = literalExample "[ pkgs.gnome3.gpaste ]";
diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 0c4753e43450..55cf0dc81e80 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -25,6 +25,12 @@ in
       type = with types; listOf (enum [ "lxqt" ]);
     };
 
+    services.xserver.desktopManager.lxqt.preferredDisplayManager = mkOption {
+      internal = true;
+      default = "sddm";
+      description = "Sets the preferred display manager for this desktop manager.";
+    };
+
     environment.lxqt.excludePackages = mkOption {
       default = [];
       example = literalExample "[ pkgs.lxqt.qterminal ]";
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index eb5cabc32bfd..0b97fe69fe84 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -30,6 +30,12 @@ in
         '';
       };
 
+      preferredDisplayManager = mkOption {
+        internal = true;
+        default = "sddm";
+        description = "Sets the preferred display manager for this desktop manager.";
+      };
+
       extraPackages = mkOption {
         type = types.listOf types.package;
         default = [];
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 5cf51d4334cc..06870b96029f 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -205,6 +205,22 @@ let
       '') names}
     '';
 
+    /* Select a default display manager according to desktop manager or window
+       manager settings.
+       If the selected Dm or WM have an internal `preferredDisplayManager` option,
+       its value will be used.
+    */
+    defaultDisplayManager =
+      let
+        dmcfg = cfg.desktopManager;
+        wmcfg = cfg.windowManager;
+      in
+      if dmcfg.select != []
+         then attrByPath [ (head dmcfg.select) "preferredDisplayManager" ] "slim" dmcfg
+      else if wmcfg.select != []
+           then attrByPath [ (head wmcfg.select) "preferredDisplayManager" ] "slim" wmcfg
+      else null;
+
 in
 
 {
@@ -215,7 +231,7 @@ in
 
       select = mkOption {
         type = with types; nullOr (enum [ ]);
-        default = null;
+        default = defaultDisplayManager;
         description = ''
           Select which display manager to use.
         '';
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 4b781fc31d5a..31a7419d2cfd 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -155,7 +155,7 @@ in
 
       enable = mkOption {
         type = types.bool;
-        default = false;
+        default = cfg.displayManager != null;
         description = ''
           Whether to enable the X server.
         '';
@@ -516,8 +516,6 @@ in
 
   config = mkIf cfg.enable {
 
-    services.xserver.displayManager.select = mkDefault "slim";
-
     hardware.opengl.enable = mkDefault true;
 
     services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
