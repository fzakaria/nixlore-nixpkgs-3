From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: add systemd.user.dbus.enable option
Date: Fri, 02 Sep 2016 14:30:07 +0000
Message-ID: <18222.patch.3df1dac50c21@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222/commits/3df1dac50c21968915f17a9eecc36bec91e55549
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/dbus.nix | 21 ++++++++++++++++++++-
 nixos/modules/services/x11/xserver.nix |  2 +-
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index 625f7513e378..346e8152f743 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -77,6 +77,19 @@ in
 
     };
 
+    systemd.user.dbus = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Start the session D-Bus instance on-demand via a systemd user
+          service. This is upstream's recommended way to start D-Bus.
+        '';
+      };
+
+    };
+
   };
 
 
@@ -84,6 +97,12 @@ in
 
   config = mkIf cfg.enable {
 
+    warnings =
+      lib.optional
+        (config.systemd.user.dbus.enable
+         && config.services.xserver.startDbusSession)
+        "systemd.user.dbus.enable should not be set at the same time as services.xserver.startDbusSession";
+
     environment.systemPackages = [ pkgs.dbus.daemon pkgs.dbus_tools ];
 
     environment.etc = singleton
@@ -122,7 +141,7 @@ in
 
     systemd.services.dbus.restartTriggers = [ configDir ];
 
-    systemd.user = {
+    systemd.user = mkIf config.systemd.user.dbus.enable {
       services.dbus = {
         description = "D-Bus User Message Bus";
         requires = [ "dbus.socket" ];
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index b03f70385b1f..3da2f04040ca 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -228,7 +228,7 @@ in
 
       startDbusSession = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = ''
           Whether to start a new DBus session when you log in with dbus-launch.
         '';
