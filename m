From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rootston: Use an attrset for merging of configuration options
Date: Tue, 03 Apr 2018 18:02:51 +0000
Message-ID: <38401.patch.f3e53752d5ef@nixpkgs.nixlore.dev>
In-Reply-To: <38401@nixpkgs.nixlore.dev>
References: <38401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38401/commits/f3e53752d5efbb06fa78188485afdf38bb962153
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is not backwards compatible, but rootston isn't intended to
be used as a "real" window manager (i.e. it shouldn't break anyone's
setup).
---
 nixos/modules/programs/rootston.nix | 43 +++++++++++++++--------------
 1 file changed, 23 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/programs/rootston.nix b/nixos/modules/programs/rootston.nix
index 842d9e6cfb48..74e617aaa567 100644
--- a/nixos/modules/programs/rootston.nix
+++ b/nixos/modules/programs/rootston.nix
@@ -53,26 +53,28 @@ in {
     };
 
     config = mkOption {
-      type = types.str;
-      default = ''
-        [keyboard]
-        meta-key = Logo
+      type = types.attrs;
+      default = {
+        keyboard = {
+          meta-key = "Logo";
+        };
 
-        # Sway/i3 like Keybindings
-        # Maps key combinations with commands to execute
-        # Commands include:
-        # - "exit" to stop the compositor
-        # - "exec" to execute a shell command
-        # - "close" to close the current view
-        # - "next_window" to cycle through windows
-        [bindings]
-        Logo+Shift+e = exit
-        Logo+q = close
-        Logo+m = maximize
-        Alt+Tab = next_window
-        Logo+Return = exec weston-terminal
-        Logo+d = exec rofi -show run
-      '';
+        bindings = {
+          # Sway/i3 like Keybindings
+          # Maps key combinations with commands to execute
+          # Commands include:
+          # - "exit" to stop the compositor
+          # - "exec" to execute a shell command
+          # - "close" to close the current view
+          # - "next_window" to cycle through windows
+          "Logo+Shift+e" = "exit";
+          "Logo+q" = "close";
+          "Logo+m" = "maximize";
+          "Alt+Tab" = "next_window";
+          "Logo+Return" = "exec weston-terminal";
+          "Logo+d" = "exec rofi -show run";
+        };
+      };
       description = ''
         Default configuration for rootston (used when called without any
         parameters).
@@ -91,7 +93,8 @@ in {
   };
 
   config = mkIf cfg.enable {
-    environment.etc."rootston.ini".text = cfg.config;
+    environment.etc."rootston.ini".text = lib.generators.toINI {}
+      cfg.config;
     environment.systemPackages = [ rootstonWrapped ] ++ cfg.extraPackages;
 
     hardware.opengl.enable = mkDefault true;
