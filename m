From: "Joel Rivera" <rivera@joel.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add assertions for the new nixos/dockd service.
Date: Sun, 04 Nov 2018 09:52:39 +0000
Message-ID: <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
In-Reply-To: <49734@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734/commits/07a4b64deac13e69850582f70aacc14b7d55ff32
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/dockd.nix | 126 +++++++++++++++++-----
 1 file changed, 97 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
index a89abcdd7ef2..c308b67db641 100644
--- a/nixos/modules/services/hardware/dockd.nix
+++ b/nixos/modules/services/hardware/dockd.nix
@@ -21,6 +21,8 @@ in
       description = ''
         Path to the file that will store the configuration of the
         environment when the ThinkPad is placed on the dock.
+
+        Make sure the file exists and is writable by the user of the session.
       '';
     };
 
@@ -29,65 +31,131 @@ in
       default = "/etc/dockd/undocked.conf";
       description = ''
         Path to the file that will store the configuration of the
-         environment when the ThinkPad is removed from the dock.
+        environment when the ThinkPad is removed from the dock.
+
+        Make sure the file exists and is writable by the user of the session.
       '';
     };
 
     dockHookPath = mkOption {
       type = types.str;
-      default = "/etc/dockd/dock.hook";
+      default = "";
       description = ''
-        Path to the executable to execute when the ThinkPad is placed
-        on the dock.
-        Ignored if the "dockHook" option is set.
+        Path to the executable to run when the ThinkPad is placed on the dock.
+        If set, make sure the file exists and is executable by the user of the session.
+
+        Example: "/etc/dockd/dock.hook"
+
+        This option is mutually exclusive the "dockHook" option.
       '';
     };
 
     dockHook = mkOption {
-      type = types.str;
-      default = "";
+      type = with types; nullOr str;
+      default = null;
       description = ''
         Script to be executed when the ThinkPad is placed on the dock.
-        If defined, the "dockHookPath" option will be ignored.
+        If is set to null (the default) then create dummy script to
+        fulfill the expectations of dockd.
+
+        Example:  "echo docked"
+
+        This option is mutually exclusive to the "dockHookPath" option.
       '';
     };
 
     undockHookPath = mkOption {
       type = types.str;
-      default = "/etc/dockd/undock.hook";
+      default = "";
       description = ''
-        Path to the executable to trigger when the ThinkPad is removed
-        from the dock.
-        Ignored if the "undockHook" option is set.
+        Path to the executable to run when the ThinkPad is removed from the dock.
+
+        Example: "/etc/dockd/undock.hook"
+
+        If set, make sure the file exists and is executable by the user of the session.
+
+        This option is mutually exclusive to the "undockHook" option.
       '';
     };
 
     undockHook = mkOption {
-      type = types.str;
-      default = "";
+      type = with types; nullOr str;
+      default = null;
       description = ''
         Script to be executed when the ThinkPad is removed from the dock.
-        If defined, the "undockHookPath" option will be ignored.
+        If is set to null (the default) then create dummy script to
+        fulfill the expectations of dockd.
+
+        Example:  "echo undocked"
+
+        This option is mutually exclusive to the "undockHookPath" option.
       '';
     };
 
   };
   ##################################################
   config =
-  let
-    # override the paths on which the dockd executable
-    # should lookup for the configuration and hook scripts
-    dockd =
-     pkgs.dockd.override {
-       inherit (cfg) dockedConfPath undockedConfPath;
-       dockHookPath = (if cfg.dockHook != ""
-                       then pkgs.writeScript "dock.hook"
-                       else cfg.dockHookPath);
-       undockHookPath = (if cfg.undockHook != ""
-                         then pkgs.writeScript "undock.hook" cfg.undockHook
-                         else cfg.undockHookPath);
-     };
-  in mkIf cfg.enable {
+    let
+       # override the paths on which the dockd executable
+       # should lookup for the configuration and hook scripts
+       dockd =
+        # configure a default script content if the dockHook or undockHook hook is
+        # set to null, specified that the user is not interested on doing nothing
+        # with the hooks
+        let
+          dockHook = if cfg.dockHook == null then "exit 0" else cfg.dockHook;
+          undockHook = if cfg.undockHook == null then "exit 0" else cfg.undockHook;
+          inherit(pkgs) writeScript;
+        in
+        pkgs.dockd.override {
+          inherit (cfg) dockedConfPath undockedConfPath;
+          dockHookPath = (if dockHook  != ""
+                          then writeScript "dock.hook" dockHook
+                          else cfg.dockHookPath);
+          undockHookPath = (if undockHook  != ""
+                            then writeScript "undock.hook" undockHook
+                            else cfg.undockHookPath);
+        };
+    in
+    mkIf cfg.enable {
+    assertions = [
+      # verify that only one of (dockHook | dockHookPath) is defined
+      {
+        assertion =
+         if ((cfg.dockHook != null && cfg.dockHook != "") && (cfg.dockHookPath != ""))
+         then false else true;
+        message = ''
+        You have to define ONLY one of "dockHook" or "dockHookPath"
+        '';
+      }
+      # verify that only one of (undockHook | undockHookPath) is defined
+      {
+        assertion =
+          if ((cfg.undockHook != null && cfg.undockHook != "") && (cfg.undockHookPath != ""))
+          then false else true;
+        message = ''
+        You have to define ONLY one of "undockHook" or "undockHookPath"
+        '';
+      }
+      # if the dockHookPath is used, verify the path exists
+      {
+        assertion =
+          if cfg.dockHookPath != "" then
+          (builtins.pathExists cfg.dockHookPath) else true;
+        message = ''
+          The path in "dockHookPath" does not exists.
+        '';
+      }
+      # if the undockHookPath is used, verify the path exists
+      {
+        assertion =
+         if cfg.undockHookPath != "" then
+         (builtins.pathExists cfg.undockHookPath) else true;
+        message = ''
+          The path in "undockHookPath" does not exists.
+        '';
+      }
+    ];
     services.acpid.enable = true; # required for libthinkpad
     environment.systemPackages = [ dockd ];
     systemd.user.services.dockd = {
