From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/common/etag: split out of nixos/tests/nginx-etag
Date: Sun, 22 Mar 2020 00:37:57 +0000
Message-ID: <83111.patch.5381e4e0b34c@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111/commits/5381e4e0b34c94b4ab286211ab96377c6627c1e7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/etag/default.nix       | 72 ++++++++++++++++++
 nixos/tests/common/etag/test-1/index.html |  3 +
 nixos/tests/common/etag/test-1/script.js  |  1 +
 nixos/tests/common/etag/test-2/index.html |  3 +
 nixos/tests/common/etag/test-2/script.js  |  1 +
 nixos/tests/nginx-etag.nix                | 89 ++---------------------
 6 files changed, 85 insertions(+), 84 deletions(-)
 create mode 100644 nixos/tests/common/etag/default.nix
 create mode 100644 nixos/tests/common/etag/test-1/index.html
 create mode 100644 nixos/tests/common/etag/test-1/script.js
 create mode 100644 nixos/tests/common/etag/test-2/index.html
 create mode 100644 nixos/tests/common/etag/test-2/script.js

diff --git a/nixos/tests/common/etag/default.nix b/nixos/tests/common/etag/default.nix
new file mode 100644
index 000000000000..553364d3ad39
--- /dev/null
+++ b/nixos/tests/common/etag/default.nix
@@ -0,0 +1,72 @@
+{ name, serverConfig }:
+
+import ../../make-test-python.nix {
+  inherit name;
+
+  nodes = {
+    server = { lib, pkgs, ... } @ args: with lib; {
+      options.test-support.etag.root = mkOption {
+        default = ./test-1;
+      };
+
+      config = serverConfig args // {
+        specialisation.test-2.configuration = {
+          test-support.etag.root = ./test-2;
+        };
+
+        networking.firewall.allowedTCPPorts = [ 80 ];
+      };
+    };
+
+    client = { pkgs, lib, ... }: {
+      virtualisation.memorySize = 512;
+
+      environment.systemPackages = let
+        testRunner = pkgs.writers.writePython3Bin "test-runner" {
+          libraries = [ pkgs.python3Packages.selenium ];
+        } ''
+          import os
+          import time
+
+          from selenium.webdriver import Firefox
+          from selenium.webdriver.firefox.options import Options
+
+          options = Options()
+          options.add_argument('--headless')
+          driver = Firefox(options=options)
+
+          driver.implicitly_wait(20)
+          driver.get('http://server')
+          driver.find_element_by_xpath('//div[@foo="1"]')
+          open('/tmp/test-1-complete', 'w').close()
+
+          while not os.path.exists('/tmp/test-2-ready'):
+              time.sleep(0.5)
+
+          driver.get('http://server')
+          driver.find_element_by_xpath('//div[@foo="2"]')
+          open('/tmp/test-2-complete', 'w').close()
+        '';
+      in [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner ];
+    };
+  };
+
+  testScript = { nodes, ... }: let
+    inherit (nodes.server.config.system.build) toplevel;
+  in ''
+    start_all()
+
+    server.wait_for_unit("multi-user.target")
+    client.wait_for_unit("multi-user.target")
+
+    client.execute("test-runner &")
+    client.wait_for_file("/tmp/test-1-complete")
+
+    server.succeed(
+        "${toplevel}/specialisation/test-2/bin/switch-to-configuration test"
+    )
+
+    client.succeed("touch /tmp/test-2-ready")
+    client.wait_for_file("/tmp/test-2-complete")
+  '';
+}
diff --git a/nixos/tests/common/etag/test-1/index.html b/nixos/tests/common/etag/test-1/index.html
new file mode 100644
index 000000000000..e498ee8bd578
--- /dev/null
+++ b/nixos/tests/common/etag/test-1/index.html
@@ -0,0 +1,3 @@
+<!DOCTYPE html>
+<div id="container"></div>
+<script src="script.js"></script>
diff --git a/nixos/tests/common/etag/test-1/script.js b/nixos/tests/common/etag/test-1/script.js
new file mode 100644
index 000000000000..8cbe4e825b28
--- /dev/null
+++ b/nixos/tests/common/etag/test-1/script.js
@@ -0,0 +1 @@
+document.getElementById('container').setAttribute('foo', '1');
diff --git a/nixos/tests/common/etag/test-2/index.html b/nixos/tests/common/etag/test-2/index.html
new file mode 100644
index 000000000000..e498ee8bd578
--- /dev/null
+++ b/nixos/tests/common/etag/test-2/index.html
@@ -0,0 +1,3 @@
+<!DOCTYPE html>
+<div id="container"></div>
+<script src="script.js"></script>
diff --git a/nixos/tests/common/etag/test-2/script.js b/nixos/tests/common/etag/test-2/script.js
new file mode 100644
index 000000000000..930cf89af0e1
--- /dev/null
+++ b/nixos/tests/common/etag/test-2/script.js
@@ -0,0 +1 @@
+document.getElementById('container').setAttribute('foo', '2');
diff --git a/nixos/tests/nginx-etag.nix b/nixos/tests/nginx-etag.nix
index 63ab2e0c6c27..cfd680cbe6e2 100644
--- a/nixos/tests/nginx-etag.nix
+++ b/nixos/tests/nginx-etag.nix
@@ -1,89 +1,10 @@
-import ./make-test-python.nix {
+import ./common/etag {
   name = "nginx-etag";
 
-  nodes = {
-    server = { pkgs, lib, ... }: {
-      networking.firewall.enable = false;
-      services.nginx.enable = true;
-      services.nginx.virtualHosts.server = {
-        root = pkgs.runCommandLocal "testdir" {} ''
-          mkdir "$out"
-          cat > "$out/test.js" <<EOF
-          document.getElementById('foobar').setAttribute('foo', 'bar');
-          EOF
-          cat > "$out/index.html" <<EOF
-          <!DOCTYPE html>
-          <div id="foobar">test</div>
-          <script src="test.js"></script>
-          EOF
-        '';
-      };
-
-      specialisation.pass-checks.configuration = {
-        services.nginx.virtualHosts.server = {
-          root = lib.mkForce (pkgs.runCommandLocal "testdir2" {} ''
-            mkdir "$out"
-            cat > "$out/test.js" <<EOF
-            document.getElementById('foobar').setAttribute('foo', 'yay');
-            EOF
-            cat > "$out/index.html" <<EOF
-            <!DOCTYPE html>
-            <div id="foobar">test</div>
-            <script src="test.js"></script>
-            EOF
-          '');
-        };
-      };
-    };
-
-    client = { pkgs, lib, ... }: {
-      virtualisation.memorySize = 512;
-      environment.systemPackages = let
-        testRunner = pkgs.writers.writePython3Bin "test-runner" {
-          libraries = [ pkgs.python3Packages.selenium ];
-        } ''
-          import os
-          import time
-
-          from selenium.webdriver import Firefox
-          from selenium.webdriver.firefox.options import Options
-
-          options = Options()
-          options.add_argument('--headless')
-          driver = Firefox(options=options)
-
-          driver.implicitly_wait(20)
-          driver.get('http://server/')
-          driver.find_element_by_xpath('//div[@foo="bar"]')
-          open('/tmp/passed_stage1', 'w')
-
-          while not os.path.exists('/tmp/proceed'):
-              time.sleep(0.5)
-
-          driver.get('http://server/')
-          driver.find_element_by_xpath('//div[@foo="yay"]')
-          open('/tmp/passed', 'w')
-        '';
-      in [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner ];
+  serverConfig = { config, ... }: {
+    services.nginx = {
+      enable = true;
+      virtualHosts.server.root = config.test-support.etag.root;
     };
   };
-
-  testScript = { nodes, ... }: let
-    inherit (nodes.server.config.system.build) toplevel;
-    newSystem = "${toplevel}/specialisation/pass-checks";
-  in ''
-    start_all()
-
-    server.wait_for_unit("nginx.service")
-    client.wait_for_unit("multi-user.target")
-    client.execute("test-runner &")
-    client.wait_for_file("/tmp/passed_stage1")
-
-    server.succeed(
-        "${newSystem}/bin/switch-to-configuration test >&2"
-    )
-    client.succeed("touch /tmp/proceed")
-
-    client.wait_for_file("/tmp/passed")
-  '';
 }
