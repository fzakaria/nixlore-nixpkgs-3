From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Add sinopia, npm registry server
Date: Fri, 12 Jun 2015 09:27:50 +0000
Message-ID: <8304.patch.561cbe2070e7@nixpkgs.nixlore.dev>
In-Reply-To: <8304@nixpkgs.nixlore.dev>
References: <8304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8304/commits/561cbe2070e7484bd62cb9310d07a6dc8cc21f1b
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix              |   2 +
 nixos/modules/module-list.nix           |   1 +
 nixos/modules/services/misc/sinopia.nix | 104 ++++++++++++++++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/services/misc/sinopia.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d283a633734a..ef87bbe6d5a8 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -220,6 +220,7 @@
       grafana = 196;
       skydns = 197;
       ripple-rest = 198;
+      sinopia = 199;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -418,6 +419,7 @@
       #grafana = 196; #unused
       #skydns = 197; #unused
       #ripple-rest = 198; #unused
+      #sinopia = 199; #unused
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d33d3ca91d41..41d306dc9498 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -215,6 +215,7 @@
   ./services/misc/ripple-rest.nix
   ./services/misc/ripple-data-api.nix
   ./services/misc/rogue.nix
+  ./services/misc/sinopia.nix
   ./services/misc/siproxd.nix
   ./services/misc/svnserve.nix
   ./services/misc/synergy.nix
diff --git a/nixos/modules/services/misc/sinopia.nix b/nixos/modules/services/misc/sinopia.nix
new file mode 100644
index 000000000000..dd5a3b1e6d7f
--- /dev/null
+++ b/nixos/modules/services/misc/sinopia.nix
@@ -0,0 +1,104 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.sinopia;
+
+  configFile = pkgs.writeText "sinopia.json" (builtins.toJSON ({
+    storage = cfg.storagePath;
+    uplinks.npmjs.url = "https://registry.npmjs.org/";
+    auth = optionalAttrs (cfg.auth != null) {
+      htpasswd = {
+        file = cfg.auth;
+        max_users = -1;
+      };
+    };
+    web.enable = false;
+    packages = {
+      "@*/\*" = {
+        allow_access = "\$" + cfg.allowAccess;
+        allow_publish = "\$" + cfg.allowPublish;
+      };
+      "*" = {
+        allow_access = "\$" + cfg.allowAccess;
+        allow_publish = "\$" + cfg.allowPublish;
+        proxy = "npmjs";
+      };
+    };
+    logs = [{type = "stdout"; format = "pretty"; level = "http";}];
+  } // cfg.extraConfig));
+in {
+  options.services.sinopia = {
+    enable = mkEnableOption "Whether to enable sinopia npm registry service.";
+
+    host = mkOption {
+      description = "Sinopia listening host.";
+      default = "localhost";
+      type = types.str;
+    };
+
+    port = mkOption {
+      description = "Sinopia listening port.";
+      default = 4873;
+      type = types.int;
+    };
+
+    auth = mkOption {
+      description = "Sinopia htaccess file.";
+      default = null;
+      type = types.nullOr types.path;
+    };
+
+    allowAccess = mkOption {
+      description = "Users who can access packages.";
+      default = "all";
+      type = types.enum ["all" "anonymous" "authenticated"];
+    };
+
+    allowPublish = mkOption {
+      description = "Sinopia roles that can publish packages.";
+      default = "authenticated";
+      type = types.enum ["all" "anonymous" "authenticated"];
+    };
+
+    storagePath = mkOption {
+      description = "Sinopia storage path.";
+      default = "/var/lib/sinopia/storage";
+      type = types.path;
+    };
+
+    runPath = mkOption {
+      description = "Sinopia working directory.";
+      default = "/var/lib/sinopia";
+      type = types.path;
+    };
+
+    extraConfig = mkOption {
+      description = "Sinopia extra configuration file.";
+      default = {};
+      type = types.attrs;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.sinopia = {
+      description = "Sinopia Npm Registry Service.";
+      wantedBy = ["multi-user.target"];
+      after = ["network.target"];
+      serviceConfig = {
+        ExecStart =
+          "${pkgs.nodePackages.sinopia}/bin/sinopia --config ${configFile}";
+        User = "sinopia";
+        WorkingDirectory = cfg.runPath;
+      };
+    };
+
+    users.extraUsers.sinopia = {
+      uid = config.ids.uids.sinopia;
+      description = "Sinopia user";
+      createHome = true;
+      home = cfg.runPath;
+    };
+  };
+}
