From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/59] tomcat test: move to module
Date: Wed, 31 Aug 2016 05:14:19 +0000
Message-ID: <18142.patch.8f21ce02677c@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/8f21ce02677c4becd5e3e004e25e4d81340a32c5
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/tests/tomcat.nix     | 30 +++++++++++++++++++
 nixos/modules/services/web-servers/tomcat.nix |  4 +++
 nixos/release.nix                             |  1 -
 nixos/tests/tomcat.nix                        | 30 -------------------
 4 files changed, 34 insertions(+), 31 deletions(-)
 create mode 100644 nixos/modules/services/web-servers/tests/tomcat.nix
 delete mode 100644 nixos/tests/tomcat.nix

diff --git a/nixos/modules/services/web-servers/tests/tomcat.nix b/nixos/modules/services/web-servers/tests/tomcat.nix
new file mode 100644
index 000000000000..5333d11573ff
--- /dev/null
+++ b/nixos/modules/services/web-servers/tests/tomcat.nix
@@ -0,0 +1,30 @@
+{ pkgs, ...} : {
+  name = "tomcat";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ eelco chaoflow ];
+  };
+
+  nodes = {
+    server =
+      { pkgs, config, ... }:
+
+      { services.tomcat.enable = true;
+        services.httpd.enable = true;
+        services.httpd.adminAddr = "foo@bar.com";
+        services.httpd.extraSubservices =
+          [ { serviceType = "tomcat-connector"; } ];
+        networking.firewall.allowedTCPPorts = [ 80 ];
+      };
+
+    client = { };
+  };
+
+  testScript = ''
+    startAll;
+
+    $server->waitForUnit("tomcat");
+    $client->waitForUnit("network.target");
+    $client->waitUntilSucceeds("curl --fail http://server/examples/servlets/servlet/HelloWorldExample");
+    $client->waitUntilSucceeds("curl --fail http://server/examples/jsp/jsp2/simpletag/hello.jsp");
+  '';
+}
diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index 943415e08c64..bc205610968a 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -365,4 +365,8 @@ in
 
   };
 
+  meta.tests = {
+    tomcat = ./tests/tomcat.nix;
+  };
+
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index fe9775cf4a3c..2ece8d8bead1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -298,7 +298,6 @@ in rec {
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.samba = callTest tests/samba.nix {};
   tests.simple = callTest tests/simple.nix {};
-  tests.tomcat = callTest tests/tomcat.nix {};
   tests.udisks2 = callTest tests/udisks2.nix {};
   tests.virtualbox = callSubTests tests/virtualbox.nix { system = "x86_64-linux"; };
   tests.xfce = callTest tests/xfce.nix {};
diff --git a/nixos/tests/tomcat.nix b/nixos/tests/tomcat.nix
deleted file mode 100644
index 475c947e72d9..000000000000
--- a/nixos/tests/tomcat.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "tomcat";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ eelco chaoflow ];
-  };
-
-  nodes = {
-    server =
-      { pkgs, config, ... }:
-
-      { services.tomcat.enable = true;
-        services.httpd.enable = true;
-        services.httpd.adminAddr = "foo@bar.com";
-        services.httpd.extraSubservices =
-          [ { serviceType = "tomcat-connector"; } ];
-        networking.firewall.allowedTCPPorts = [ 80 ];
-      };
-
-    client = { };
-  };
-
-  testScript = ''
-    startAll;
-
-    $server->waitForUnit("tomcat");
-    $client->waitForUnit("network.target");
-    $client->waitUntilSucceeds("curl --fail http://server/examples/servlets/servlet/HelloWorldExample");
-    $client->waitUntilSucceeds("curl --fail http://server/examples/jsp/jsp2/simpletag/hello.jsp");
-  '';
-})
