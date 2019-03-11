From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] add sleep(1) in ETag test (race condition) and rewrite rebuild-switch using `nesting.clone`
Date: Mon, 11 Mar 2019 18:32:21 +0000
Message-ID: <57429.patch.5f86231d7673@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429/commits/5f86231d7673fd103634993632c5c937a2b28013
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx.nix | 51 ++++++++++++++++++++-----------------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index cad9ba63a054..d0b7306ae83b 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -10,8 +10,8 @@ import ./make-test.nix ({ pkgs, ... }: {
     maintainers = [ mbbx6spp ];
   };
 
-  nodes = let
-    commonConfig = { pkgs, ... }: {
+  nodes = {
+    webserver = { pkgs, lib, ... }: {
       services.nginx.enable = true;
       services.nginx.commonHttpConfig = ''
         log_format ceeformat '@cee: {"status":"$status",'
@@ -43,35 +43,31 @@ import ./make-test.nix ({ pkgs, ... }: {
       services.nginx.enableReload = true;
 
       nesting.clone = [
-          {
-            services.nginx.virtualHosts."1.my.test".listen = [ { addr = "127.0.0.1"; port = 8080; }];
-          }
+        {
+          services.nginx.virtualHosts.localhost = {
+            root = lib.mkForce (pkgs.runCommand "testdir2" {} ''
+              mkdir "$out"
+              echo content changed > "$out/index.html"
+            '');
+          };
+        }
 
-          {
-            services.nginx.package = pkgs.nginxUnstable;
-          }
-      ];
+        {
+          services.nginx.virtualHosts."1.my.test".listen = [ { addr = "127.0.0.1"; port = 8080; }];
+        }
 
+        {
+          services.nginx.package = pkgs.nginxUnstable;
+        }
+      ];
     };
-  in {
-    webserver = commonConfig;
 
-    newwebserver = { pkgs, lib, ... }: {
-      imports = [ commonConfig ];
-      services.nginx.virtualHosts.localhost = {
-        root = lib.mkForce (pkgs.runCommand "testdir2" {} ''
-          mkdir "$out"
-          echo hello world > "$out/index.html"
-        '');
-      };
-    };
   };
 
   testScript = { nodes, ... }: let
-    newServerSystem = nodes.newwebserver.config.system.build.toplevel;
-    switch = "${newServerSystem}/bin/switch-to-configuration test";
-    c1System = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-1";
-    c2System = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-2";
+    etagSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-1";
+    justReloadSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-2";
+    reloadRestartSystem = "${nodes.webserver.config.system.build.toplevel}/fine-tune/child-3";
   in ''
     my $url = 'http://localhost/index.html';
 
@@ -93,20 +89,21 @@ import ./make-test.nix ({ pkgs, ... }: {
 
     subtest "check ETag if serving Nix store paths", sub {
       my $oldEtag = checkEtag;
-      $webserver->succeed('${switch}');
+      $webserver->succeed("${etagSystem}/bin/switch-to-configuration test >&2");
+      $webserver->sleep(1); # race condition
       my $newEtag = checkEtag;
       die "Old ETag $oldEtag is the same as $newEtag" if $oldEtag eq $newEtag;
     };
 
     subtest "config is reloaded on nixos-rebuild switch", sub {
-      $webserver->succeed("${c1System}/bin/switch-to-configuration test >&2");
+      $webserver->succeed("${justReloadSystem}/bin/switch-to-configuration test >&2");
       $webserver->waitForOpenPort("8080");
       $webserver->fail("journalctl -u nginx | grep -q -i stopped");
       $webserver->succeed("journalctl -u nginx | grep -q -i reloaded");
     };
 
     subtest "restart when nginx package changes", sub {
-      $webserver->succeed("${c2System}/bin/switch-to-configuration test >&2");
+      $webserver->succeed("${reloadRestartSystem}/bin/switch-to-configuration test >&2");
       $webserver->waitForUnit("nginx");
       $webserver->succeed("journalctl -u nginx | grep -q -i stopped");
     };
