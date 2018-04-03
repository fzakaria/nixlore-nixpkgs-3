From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rootston: Use the new preferred way to configure the keyboard
Date: Tue, 03 Apr 2018 18:02:52 +0000
Message-ID: <38401.patch.1c8fb853f2c9@nixpkgs.nixlore.dev>
In-Reply-To: <38401@nixpkgs.nixlore.dev>
References: <38401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38401/commits/1c8fb853f2c940b1261ff91bc90e77c97981a46c
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/rootston.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/rootston.nix b/nixos/modules/programs/rootston.nix
index 74e617aaa567..5371cb15e8b8 100644
--- a/nixos/modules/programs/rootston.nix
+++ b/nixos/modules/programs/rootston.nix
@@ -26,10 +26,6 @@ in {
       type = types.lines;
       default = "";
       example = ''
-        # Define a keymap (US QWERTY is the default)
-        export XKB_DEFAULT_LAYOUT=de,us
-        export XKB_DEFAULT_VARIANT=nodeadkeys
-        export XKB_DEFAULT_OPTIONS=grp:alt_shift_toggle,caps:escape
       '';
       description = ''
         Shell commands executed just before rootston is started.
@@ -81,6 +77,22 @@ in {
       '';
     };
 
+    extraConfig = mkOption {
+      type = types.attrs;
+      default = { };
+      example = {
+        keyboard = {
+          layout = "de,us";
+          variant = "nodeadkeys";
+          options = "grp:alt_shift_toggle,caps:escape";
+        };
+      };
+      description = ''
+        Extra configuration options for rootston. These options will be merged
+        with the base configuration from config (overriding existing options).
+      '';
+    };
+
     configFile = mkOption {
       type = types.path;
       default = "/etc/rootston.ini";
@@ -94,7 +106,7 @@ in {
 
   config = mkIf cfg.enable {
     environment.etc."rootston.ini".text = lib.generators.toINI {}
-      cfg.config;
+      (lib.recursiveUpdate cfg.config cfg.extraConfig);
     environment.systemPackages = [ rootstonWrapped ] ++ cfg.extraPackages;
 
     hardware.opengl.enable = mkDefault true;
