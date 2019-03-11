From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rename to enableReload
Date: Mon, 11 Mar 2019 18:32:20 +0000
Message-ID: <57429.patch.deb8cfdf8ae2@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429/commits/deb8cfdf8ae250599174bf12ba8298c61d30c81b
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix        | 13 +++++++------
 nixos/tests/nginx.nix                             | 15 +++++++--------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3bfb20f5751e..12fdb8e30d05 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -162,7 +162,7 @@ let
     ${cfg.appendConfig}
   '';
 
-  configPath = if cfg.exposeConfig
+  configPath = if cfg.enableReload
     then "/etc/nginx/nginx.conf"
     else configFile;
 
@@ -435,12 +435,13 @@ in
         ";
       };
 
-      exposeConfig = mkOption {
+      enableReload = mkOption {
         default = false;
         type = types.bool;
         description = ''
-          Whether to expose generated config file as /etc/nginx/nginx.conf.
-          This also allows nginx reload config on changes instead of restart.
+          Reload nginx when configuration file changes (instead of restart).
+          The configuration file is exposed at <filename>/etc/nginx/nginx.conf</filename>.
+          See also <literal>systemd.services.*.restartIfChanged</literal>.
         '';
       };
 
@@ -662,11 +663,11 @@ in
       };
     };
 
-    environment.etc."nginx/nginx.conf" = mkIf cfg.exposeConfig {
+    environment.etc."nginx/nginx.conf" = mkIf cfg.enableReload {
       source = configFile;
     };
 
-    systemd.services.nginx-config-reload = mkIf cfg.exposeConfig {
+    systemd.services.nginx-config-reload = mkIf cfg.enableReload {
       wantedBy = [ "nginx.service" ];
       restartTriggers = [ configFile ];
       script = ''
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 005ce09a4511..cad9ba63a054 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -43,14 +43,13 @@ import ./make-test.nix ({ pkgs, ... }: {
       services.nginx.enableReload = true;
 
       nesting.clone = [
-          ({ ... }: {
-            _module.args.nodes = nodes;
+          {
             services.nginx.virtualHosts."1.my.test".listen = [ { addr = "127.0.0.1"; port = 8080; }];
-          })
-          ({ pkgs, ... }: {
-            _module.args.nodes = nodes;
+          }
+
+          {
             services.nginx.package = pkgs.nginxUnstable;
-          })
+          }
       ];
 
     };
@@ -104,12 +103,12 @@ import ./make-test.nix ({ pkgs, ... }: {
       $webserver->waitForOpenPort("8080");
       $webserver->fail("journalctl -u nginx | grep -q -i stopped");
       $webserver->succeed("journalctl -u nginx | grep -q -i reloaded");
-    }
+    };
 
     subtest "restart when nginx package changes", sub {
       $webserver->succeed("${c2System}/bin/switch-to-configuration test >&2");
       $webserver->waitForUnit("nginx");
       $webserver->succeed("journalctl -u nginx | grep -q -i stopped");
-    }
+    };
   '';
 })
