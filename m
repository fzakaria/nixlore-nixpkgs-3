From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] reindet with 2 spaces
Date: Mon, 09 May 2016 09:04:04 +0000
Message-ID: <15315.patch.c7fb2dbd09af@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/c7fb2dbd09afcdd7661fc76a4627f8a163b90ccd
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/haproxy.nix | 69 ++++++++++----------
 1 file changed, 33 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/flyingcircus/roles/haproxy.nix b/nixos/modules/flyingcircus/roles/haproxy.nix
index 6d86f46c518f..7742327ee413 100644
--- a/nixos/modules/flyingcircus/roles/haproxy.nix
+++ b/nixos/modules/flyingcircus/roles/haproxy.nix
@@ -1,57 +1,54 @@
 { config, lib, pkgs, ... }: with lib;
 
-
 let
-    nonEmptyString = string: if lib.stringLength string > 0 then true else false;
-    configFromFile = file: default: lib.findFirst (nonEmptyString) default [
-        (if (builtins.pathExists file)
-            then builtins.readFile file
-            else "")
-        ];
-
-    haproxyCfg = configFromFile /etc/haproxy/haproxy.cfg
-            ''
-                frontend http
-                    bind 127.0.0.1:8002
-            '';
+  nonEmptyString = string: if lib.stringLength string > 0 then true else false;
+  configFromFile = file: default: lib.findFirst (nonEmptyString) default [
+    (if (builtins.pathExists file)
+     then builtins.readFile file
+     else "")
+  ];
+
+  haproxyCfg = configFromFile /etc/haproxy/haproxy.cfg ''
+    frontend http
+    bind 127.0.0.1:8002
+  '';
 
 in
 
 {
 
-    options = {
-
-        flyingcircus.roles.haproxy = {
+  options = {
 
-            enable = mkOption {
-                type = types.bool;
-                default = false;
-                description = "Enable the Flying Circus haproxy server role.";
-            };
+    flyingcircus.roles.haproxy = {
 
-        };
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the Flying Circus haproxy server role.";
+      };
 
     };
 
-    config = mkIf config.flyingcircus.roles.haproxy.enable {
+  };
 
-        services.haproxy.enable = true;
-        services.haproxy.config = haproxyCfg;
+  config = mkIf config.flyingcircus.roles.haproxy.enable {
 
-        jobs.fcio-stubs-haproxy = {
-            description = "Create FC IO stubs haproxy";
-            task = true;
+    services.haproxy.enable = true;
+    services.haproxy.config = haproxyCfg;
 
-            startOn = "started networking";
+    jobs.fcio-stubs-haproxy = {
+      description = "Create FC IO stubs haproxy";
+      task = true;
 
-            script =
-                ''
-                    mkdir -p /etc/haproxy
-                    test -L  /etc/haproxy.cfg || ln -s /etc/haproxy/haproxy.cfg /etc/haproxy.cfg
-                    chown -R vagrant: /etc/haproxy.cfg /etc/haproxy
-                '';
-        };
+      startOn = "started networking";
 
+      script = ''
+        mkdir -p /etc/haproxy
+        test -L  /etc/haproxy.cfg || ln -s /etc/haproxy/haproxy.cfg /etc/haproxy.cfg
+        chown -R vagrant: /etc/haproxy.cfg /etc/haproxy
+      '';
     };
 
+  };
+
 }
