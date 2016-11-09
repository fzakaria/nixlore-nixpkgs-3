From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos: update window manager usages
Date: Wed, 09 Nov 2016 02:54:48 +0000
Message-ID: <20271.patch.0987beaa1e59@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/0987beaa1e59100bd994986bd9a36e6dc0454094
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/x-windows.xml      |  8 ++++----
 nixos/lib/testing.nix                             |  3 +--
 .../services/x11/display-managers/default.nix     |  7 +++++++
 .../services/x11/display-managers/lightdm.nix     | 14 +-------------
 .../services/x11/display-managers/sddm.nix        | 15 +--------------
 nixos/tests/common/x11.nix                        |  3 +--
 nixos/tests/i3wm.nix                              |  3 +--
 nixos/tests/lightdm.nix                           |  3 +--
 nixos/tests/sddm.nix                              |  3 +--
 nixos/tests/slim.nix                              |  3 +--
 10 files changed, 19 insertions(+), 43 deletions(-)

diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index f1f46aa2f89c..e8d21e2cb077 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -28,10 +28,10 @@ the following lines:
 services.xserver.desktopManager.select = [ "plasma5" ];
 services.xserver.desktopManager.select = [ "xfce" ];
 services.xserver.desktopManager.select = [ "gnome3" ];
-services.xserver.windowManager.xmonad.enable = true;
-services.xserver.windowManager.twm.enable = true;
-services.xserver.windowManager.icewm.enable = true;
-services.xserver.windowManager.i3.enable = true;
+services.xserver.windowManager.select = [ "xmonad" ];
+services.xserver.windowManager.select = [ "twm" ];
+services.xserver.windowManager.select = [ "icewm" ];
+services.xserver.windowManager.select = [ "i3" ];
 </programlisting>
 </para>
 
diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 92bc8b26eded..8152f982cf7d 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -210,8 +210,7 @@ rec {
           virtualisation.memorySize = 1024;
           services.xserver.enable = true;
           services.xserver.displayManager.select = "auto";
-          services.xserver.windowManager.default = "icewm";
-          services.xserver.windowManager.icewm.enable = true;
+          services.xserver.windowManager.select = [ "icewm" ];
         };
     in
       runInMachine ({
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 813929e8f1e3..5cf51d4334cc 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -221,6 +221,13 @@ in
         '';
       };
 
+      defaultSessionName = mkOption {
+        type = types.str;
+        default = "${defaultDM}+${defaultWM}";
+        internal = true;
+        description = "Name of the default session.";
+      };
+
       xauthBin = mkOption {
         internal = true;
         default = "${xorg.xauth}/bin/xauth";
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index f02bc229aa50..b7a2a21402c6 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -52,16 +52,11 @@ let
       ${optionalString cfg.autoLogin.enable ''
         autologin-user = ${cfg.autoLogin.user}
         autologin-user-timeout = ${toString cfg.autoLogin.timeout}
-        autologin-session = ${defaultSessionName}
+        autologin-session = ${dmcfg.defaultSessionName}
       ''}
       ${cfg.extraSeatDefaults}
     '';
 
-  defaultSessionName =
-    let
-      dm = xcfg.desktopManager.default;
-      wm = xcfg.windowManager.default;
-    in dm + optionalString (wm != "none") ("+" + wm);
 in
 {
   # Note: the order in which lightdm greeter modules are imported
@@ -168,13 +163,6 @@ in
           LightDM auto-login requires services.xserver.displayManager.lightdm.autoLogin.user to be set
         '';
       }
-      { assertion = cfg.autoLogin.enable -> elem defaultSessionName dmcfg.session.names;
-        message = ''
-          LightDM auto-login requires that services.xserver.desktopManager.default and
-          services.xserver.windowMananger.default are set to valid values. The current
-          default session: ${defaultSessionName} is not valid.
-        '';
-      }
       { assertion = !cfg.greeter.enable -> (cfg.autoLogin.enable && cfg.autoLogin.timeout == 0);
         message = ''
           LightDM can only run without greeter if automatic login is enabled and the timeout for it
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 1f0ce4ee8b60..07ce6ea65772 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -58,19 +58,13 @@ let
     ${optionalString cfg.autoLogin.enable ''
     [Autologin]
     User=${cfg.autoLogin.user}
-    Session=${defaultSessionName}.desktop
+    Session=${dmcfg.defaultSessionName}.desktop
     Relogin=${boolToString cfg.autoLogin.relogin}
     ''}
 
     ${cfg.extraConfig}
   '';
 
-  defaultSessionName =
-    let
-      dm = xcfg.desktopManager.default;
-      wm = xcfg.windowManager.default;
-    in dm + optionalString (wm != "none") ("+" + wm);
-
 in
 {
   options = {
@@ -187,13 +181,6 @@ in
           SDDM auto-login requires services.xserver.displayManager.sddm.autoLogin.user to be set
         '';
       }
-      { assertion = cfg.autoLogin.enable -> elem defaultSessionName dmcfg.session.names;
-        message = ''
-          SDDM auto-login requires that services.xserver.desktopManager.default and
-          services.xserver.windowMananger.default are set to valid values. The current
-          default session: ${defaultSessionName} is not valid.
-        '';
-      }
     ];
 
     services.xserver.displayManager.job = {
diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index 8d952c3a366e..bb0b91e25489 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -4,7 +4,6 @@
   services.xserver.displayManager.select = "auto";
 
   # Use IceWM as the window manager.
-  services.xserver.windowManager.default = "icewm";
-  services.xserver.windowManager.icewm.enable = true;
+  services.xserver.windowManager.select = [ "icewm" ];
 
 }
diff --git a/nixos/tests/i3wm.nix b/nixos/tests/i3wm.nix
index 4685992d7a05..6e93a7e65ee3 100644
--- a/nixos/tests/i3wm.nix
+++ b/nixos/tests/i3wm.nix
@@ -7,8 +7,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   machine = { lib, pkgs, ... }: {
     imports = [ ./common/x11.nix ./common/user-account.nix ];
     services.xserver.displayManager.auto.user = "alice";
-    services.xserver.windowManager.default = lib.mkForce "i3";
-    services.xserver.windowManager.i3.enable = true;
+    services.xserver.windowManager.select = [ "i3" ];
   };
 
   testScript = { nodes, ... }: ''
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index a9c965b8574f..37583178ffa9 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -8,8 +8,7 @@ import ./make-test.nix ({ pkgs, ...} : {
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
     services.xserver.displayManager.select = "lightdm";
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
+    services.xserver.windowManager.select = [ "icewm " ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 197f3242d424..e7a266a96f16 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -13,8 +13,7 @@ let
         imports = [ ./common/user-account.nix ];
         services.xserver.enable = true;
         services.xserver.displayManager.select = "sddm";
-        services.xserver.windowManager.default = "icewm";
-        services.xserver.windowManager.icewm.enable = true;
+        services.xserver.windowManager.select = [ "icewm " ];
       };
 
       enableOCR = true;
diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
index 1fb98ddcc9ee..3dc77fe8c48f 100644
--- a/nixos/tests/slim.nix
+++ b/nixos/tests/slim.nix
@@ -8,8 +8,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   machine = { pkgs, lib, ... }: {
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
+    services.xserver.windowManager.select = [ "icewm" ];
     services.xserver.displayManager.select = "slim";
     services.xserver.displayManager.slim = {
       # Use a custom theme in order to get best OCR results
