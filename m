From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] add sensible example configuration, README, and gennto compat symlinks
Date: Mon, 09 May 2016 09:04:06 +0000
Message-ID: <15315.patch.12d40babad95@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/12d40babad952977f275b438da6e7c06ebc1efd0
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/haproxy.nix | 65 +++++++++++++++-----
 1 file changed, 50 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/flyingcircus/roles/haproxy.nix b/nixos/modules/flyingcircus/roles/haproxy.nix
index 7742327ee413..7d19aafb422e 100644
--- a/nixos/modules/flyingcircus/roles/haproxy.nix
+++ b/nixos/modules/flyingcircus/roles/haproxy.nix
@@ -1,14 +1,17 @@
 { config, lib, pkgs, ... }: with lib;
 
 let
-  nonEmptyString = string: if lib.stringLength string > 0 then true else false;
-  configFromFile = file: default: lib.findFirst (nonEmptyString) default [
-    (if (builtins.pathExists file)
-     then builtins.readFile file
-     else "")
+  cfg = config.flyingcircus;
+
+  nonEmptyString = string: (lib.stringLength string > 0);
+  configFromFile = file: default:
+    lib.findFirst (nonEmptyString) default [
+      (if (builtins.pathExists file)
+       then builtins.readFile file
+       else "")
   ];
 
-  haproxyCfg = configFromFile /etc/haproxy/haproxy.cfg ''
+  haproxyCfg = configFromFile /etc/local/haproxy/haproxy.cfg ''
     frontend http
     bind 127.0.0.1:8002
   '';
@@ -35,20 +38,52 @@ in
 
     services.haproxy.enable = true;
     services.haproxy.config = haproxyCfg;
+    system.activationScripts.haproxy = ''
+      install -d -o ${toString config.ids.uids.haproxy} -g service -m 02775 /etc/local/haproxy
+    '';
 
-    jobs.fcio-stubs-haproxy = {
-      description = "Create FC IO stubs haproxy";
-      task = true;
+    environment.etc = {
+      "local/haproxy/README.txt".text = ''
+        HAProxy is enabled on this machine.
 
-      startOn = "started networking";
+        Put your haproxy configuration here as `haproxy.cfg`. There is also
+        an `example-configuration` here.
+      '';
+      "local/haproxy/example-configuration".text = ''
+      # haproxy configuration example - copy to haproxy.cfg and adapt.
+
+      global
+          daemon
+          chroot /var/empty
+          user haproxy
+          group haproxy
+          maxconn 4096
+
+      defaults
+          mode http
+          log global
+          option httplog
+          option dontlognull
+          option http-server-close
+          timeout connect 5s
+          timeout client 30s    # should be equal to server timeout
+          timeout server 30s    # should be equal to client timeout
+          timeout queue 25s   # discard requests sitting too long in the queue
+
+      listen http-in
+          bind 127.0.0.1:8002
+          bind ::1:8002
 
-      script = ''
-        mkdir -p /etc/haproxy
-        test -L  /etc/haproxy.cfg || ln -s /etc/haproxy/haproxy.cfg /etc/haproxy.cfg
-        chown -R vagrant: /etc/haproxy.cfg /etc/haproxy
       '';
+      "haproxy.cfg" = {
+        source = /etc/local/haproxy/haproxy.cfg;
+        enable = cfg.compat.gentoo.enable;
+      };
+      "haproxy" = {
+        source = /etc/local/haproxy;
+        enable = cfg.compat.gentoo.enable;
+      };
     };
-
   };
 
 }
