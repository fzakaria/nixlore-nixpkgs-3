From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Prevent using resources such as tcp/udp ports or socket files multiple times by accident.
Date: Sat, 03 Jan 2015 10:16:11 +0000
Message-ID: <5542.patch.69b4eb00992f@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542/commits/69b4eb00992fcf03c78a381ac0f45fa873666d57
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example usage:

  config.resources.tcp-ports.80.required_by = "httpd Apache";
  config.resources.tcp-ports.443.required_by = "httpd Apache SSL";

  config.resources.uids.2000.required_by = "mysql user";
  config.resources.gids.2000.required_by = "mysql user";

  # you might have two mysql instances running using the same gid/uids:
  config.resources.uids.2000.allowCollisions = true;
  config.resources.gids.2000.allowCollisions = true;
---
 nixos/modules/misc/resources.nix | 94 ++++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix    |  1 +
 2 files changed, 95 insertions(+)
 create mode 100644 nixos/modules/misc/resources.nix

diff --git a/nixos/modules/misc/resources.nix b/nixos/modules/misc/resources.nix
new file mode 100644
index 000000000000..b84c92f0cbe7
--- /dev/null
+++ b/nixos/modules/misc/resources.nix
@@ -0,0 +1,94 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  resourceOpt = { name, config, ... }: {
+    options = {
+
+      allowCollisions = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          If collissions are fine set to true
+        '';
+      };
+
+      required_by = mkOption {
+        type = mkOptionType {
+          name = "required_by";
+          check = isString;
+          merge = loc: defs: defs;
+        };
+
+        description = ''
+          Talks about what is requiring this resource. This helps the collision faster
+        '';
+      };
+    };
+  };
+
+  assertions_for = rname:
+    let cfg = config.resources.${rname};
+    in
+
+      foldl (assertions: name:
+        let c = cfg."${name}";
+            requires_to_str = xs: lib.concatStringsSep ", " (map (x: "${x.value} defined at ${x.file}" ) xs);
+        in if
+            name != "type"
+           && builtins.length c.required_by > 1
+           && !c.allowCollisions
+        then [{
+          assertion = false;
+          message = "Resource ${rname} ${name} would be used multiple times by ${requires_to_str c.required_by}. Set config.resources.${rname}.${name}.allowCollisions = true to ignore.";
+        }] ++ assertions else assertions
+      ) []
+      (attrNames cfg);
+
+  t = description: {
+    default = {};
+    type = types.attrsOf types.optionSet;
+    options = [ resourceOpt ];
+    inherit description;
+  };
+
+in
+
+{
+
+  options = {
+
+    resources.tcp-ports = mkOption (t "used tcp ports" // {
+      example = {
+        "80".required_by = "apache";
+        "8080".required_by = "tomcat";
+      };
+    });
+
+    resources.udp-ports = mkOption (t "used udp ports");
+
+    resources.paths = mkOption (t "used ptahs" // {
+      example = {
+        "/tmp/mysql.socket".required_by = "mysql";
+      };
+    });
+
+    resources.uids = mkOption (t "used uids");
+    resources.gids = mkOption (t "used gids");
+  };
+
+  config = {
+
+    assertions =
+         assertions_for "tcp-ports"
+      ++ assertions_for "udp-ports"
+      ++ assertions_for "paths"
+      ++ assertions_for "uids"
+      ++ assertions_for "gids"
+    ;
+
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 509634cf34c1..d1abc8620d42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -57,6 +57,7 @@
   ./misc/meta.nix
   ./misc/nixpkgs.nix
   ./misc/passthru.nix
+  ./misc/resources.nix
   ./misc/version.nix
   ./programs/atop.nix
   ./programs/bash/bash.nix
