From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/git-pages-modular: rename to match the test name
Date: Wed, 09 Sep 2026 19:59:36 +0000
Message-ID: <561714.patch.cbace064076d@nixpkgs.nixlore.dev>
In-Reply-To: <561714@nixpkgs.nixlore.dev>
References: <561714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561714/commits/cbace064076da6442fb78931a9afd1df2314cb34
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909195936.hoftAh7j_-gHAnGQvWcFNRVZ4PZRFVe-VGVwXw9T-qc@z>

The test covers the modular service. Give the file the name of its
attribute, to keep the name of the plain `git-pages` test free for a test
of the NixOS module.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01BiihzCQ1Ch7RF1GkXWn2Ua
---
 nixos/tests/all-tests.nix         |  2 +-
 nixos/tests/git-pages-modular.nix | 65 +++++++++++++++++++++++++++++++
 nixos/tests/git-pages.nix         | 65 -------------------------------
 3 files changed, 66 insertions(+), 66 deletions(-)
 create mode 100644 nixos/tests/git-pages-modular.nix
 delete mode 100644 nixos/tests/git-pages.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e7276e362108..17fc0e6c1173 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -739,7 +739,7 @@ in
   geth = runTest ./geth.nix;
   ghostunnel = runTest ./ghostunnel.nix;
   ghostunnel-modular = runTest ./ghostunnel-modular.nix;
-  git-pages-modular = runTest ./git-pages.nix;
+  git-pages-modular = runTest ./git-pages-modular.nix;
   gitdaemon = runTest ./gitdaemon.nix;
   gitea = import ./gitea.nix {
     inherit pkgs runTest;
diff --git a/nixos/tests/git-pages-modular.nix b/nixos/tests/git-pages-modular.nix
new file mode 100644
index 000000000000..c7e19b7cf846
--- /dev/null
+++ b/nixos/tests/git-pages-modular.nix
@@ -0,0 +1,65 @@
+{ pkgs, ... }:
+{
+  name = "git-pages-modular-service";
+
+  nodes.machine = { pkgs, ... }: {
+    environment.systemPackages = [ pkgs.curl ];
+
+    system.services.git-pages = {
+      imports = [ pkgs.git-pages.services.default ];
+      git-pages = {
+        settings.server = {
+          pages = "tcp/:3000";
+          caddy = "tcp/:3001";
+          metrics = "tcp/:3002";
+        };
+      };
+      systemd.service.environment.PAGES_INSECURE = "1";
+    };
+
+    services.caddy = {
+      enable = true;
+      configFile = pkgs.writeText "Caddyfile" ''
+        {
+            admin off
+            persist_config off
+            auto_https disable_redirects
+            on_demand_tls {
+                permission http http://localhost:3001
+            }
+        }
+        https://, http:// {
+          tls {
+              on_demand
+          }
+          reverse_proxy http://localhost:3000
+        }
+      '';
+    };
+
+    networking.firewall.allowedTCPPorts = [ 80 ];
+  };
+
+  testScript =
+    let
+      testSite = pkgs.runCommand "git-pages-testsite.tar" { } ''
+        echo It works! > index.html
+        tar cvf $out index.html
+      '';
+    in
+    ''
+      start_all()
+
+      machine.wait_for_unit("caddy.service")
+      machine.wait_for_open_port(80)
+      machine.wait_for_unit("git-pages.service")
+      machine.wait_for_open_port(3001)
+      machine.wait_for_open_port(3002)
+      machine.fail("curl -f http://localhost/.git-pages/health")
+      machine.succeed("curl -f http://localhost/ -X PUT --data-binary @${testSite} --header 'Content-Type: application/x-tar'")
+      machine.wait_until_succeeds("test -f /var/lib/git-pages/data/site/localhost/.index")
+      machine.succeed("curl -f http://localhost/.git-pages/health")
+      machine.succeed("curl -f http://localhost/ | grep -F 'It works!'")
+      machine.succeed("curl -f http://localhost:3002/metrics")
+    '';
+}
diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
deleted file mode 100644
index c7e19b7cf846..000000000000
--- a/nixos/tests/git-pages.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "git-pages-modular-service";
-
-  nodes.machine = { pkgs, ... }: {
-    environment.systemPackages = [ pkgs.curl ];
-
-    system.services.git-pages = {
-      imports = [ pkgs.git-pages.services.default ];
-      git-pages = {
-        settings.server = {
-          pages = "tcp/:3000";
-          caddy = "tcp/:3001";
-          metrics = "tcp/:3002";
-        };
-      };
-      systemd.service.environment.PAGES_INSECURE = "1";
-    };
-
-    services.caddy = {
-      enable = true;
-      configFile = pkgs.writeText "Caddyfile" ''
-        {
-            admin off
-            persist_config off
-            auto_https disable_redirects
-            on_demand_tls {
-                permission http http://localhost:3001
-            }
-        }
-        https://, http:// {
-          tls {
-              on_demand
-          }
-          reverse_proxy http://localhost:3000
-        }
-      '';
-    };
-
-    networking.firewall.allowedTCPPorts = [ 80 ];
-  };
-
-  testScript =
-    let
-      testSite = pkgs.runCommand "git-pages-testsite.tar" { } ''
-        echo It works! > index.html
-        tar cvf $out index.html
-      '';
-    in
-    ''
-      start_all()
-
-      machine.wait_for_unit("caddy.service")
-      machine.wait_for_open_port(80)
-      machine.wait_for_unit("git-pages.service")
-      machine.wait_for_open_port(3001)
-      machine.wait_for_open_port(3002)
-      machine.fail("curl -f http://localhost/.git-pages/health")
-      machine.succeed("curl -f http://localhost/ -X PUT --data-binary @${testSite} --header 'Content-Type: application/x-tar'")
-      machine.wait_until_succeeds("test -f /var/lib/git-pages/data/site/localhost/.index")
-      machine.succeed("curl -f http://localhost/.git-pages/health")
-      machine.succeed("curl -f http://localhost/ | grep -F 'It works!'")
-      machine.succeed("curl -f http://localhost:3002/metrics")
-    '';
-}
