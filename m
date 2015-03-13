From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem attempting to mkMultiInstance
Date: Fri, 13 Mar 2015 12:30:24 +0000
Message-ID: <6784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6784
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal of a helper function to make services run multiple instances with little effort. The interface of the default service won't change, and an "instances" submodule will be added for further instances.

However I'm getting a problem, explained below :(

```
diff --git a/lib/types.nix b/lib/types.nix
index 1e7abf3..ba0f9a5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -227,4 +227,19 @@ rec {

   };

+  mkMultiInstance = path: args: f:
+    let
+      def = f (args // { name = "default"; config = getAttrFromPath path args.config; });
+    in {
+      options = setAttrByPath path (def.options // {
+        instances = mkOption {
+          type = types.attrsOf (types.submodule f);
+          default = {};
+          description = "Additional instances of this service";
+        };
+      });
+
+      config = def.config;
+    };
+
 }
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 0af1b58..38f87da 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1,9 +1,12 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, ... }@args:

 with lib;

+let topconfig = config;
+in mkMultiInstance [ "services" "nginx" ] args ({ config, name, ... }:
+
 let
-  cfg = config.services.nginx;
+  cfg = config;
   nginx = cfg.package;
   configFile = pkgs.writeText "nginx.conf" ''
     user ${cfg.user} ${cfg.group};
@@ -20,7 +23,6 @@ in

 {
   options = {
-    services.nginx = {
       enable = mkOption {
         default = false;
         type = types.bool;
@@ -82,15 +84,13 @@ in
         description = "Group account under which nginx runs.";
       };

-    };
-
   };

   config = mkIf cfg.enable {
     # TODO: test user supplied config file pases syntax test

-    systemd.services.nginx = {
-      description = "Nginx Web Server";
+    systemd.services."nginx-${name}" = {
+      description = "Nginx Web Server - ${name}";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [ nginx ];
@@ -108,12 +108,12 @@ in
     users.extraUsers = optionalAttrs (cfg.user == "nginx") (singleton
       { name = "nginx";
         group = cfg.group;
-        uid = config.ids.uids.nginx;
+        uid = topconfig.ids.uids.nginx;
       });

     users.extraGroups = optionalAttrs (cfg.group == "nginx") (singleton
       { name = "nginx";
-        gid = config.ids.gids.nginx;
+        gid = topconfig.ids.gids.nginx;
       });
   };
-}
+})
```

I've tried this patch with the following config:

```
  services.nginx = {
    enable = true;

    instances.foo = {
      enable = true;
    };
  };
```

However it's like the submodules are called as "default" module, or anyway only the default nginx instance is running, and not the foo instance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6784
