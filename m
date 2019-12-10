From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.proxy: port to python
Date: Tue, 10 Dec 2019 21:42:36 +0000
Message-ID: <75462.patch.67a0685ad2df@nixpkgs.nixlore.dev>
In-Reply-To: <75462@nixpkgs.nixlore.dev>
References: <75462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75462/commits/67a0685ad2df7519dfbe6a3f5cc8af7a1bb649f6
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/proxy.nix | 58 +++++++++++++++++++------------------------
 1 file changed, 26 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/proxy.nix b/nixos/tests/proxy.nix
index 1f39e903cddb..70eb3919e682 100644
--- a/nixos/tests/proxy.nix
+++ b/nixos/tests/proxy.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, ...} : 
+import ./make-test-python.nix ({ pkgs, ...} :
 
 let
 
@@ -7,7 +7,7 @@ let
 
     { services.httpd.enable = true;
       services.httpd.adminAddr = "foo@example.org";
-      services.httpd.documentRoot = "${pkgs.valgrind.doc}/share/doc/valgrind/html";
+      services.httpd.documentRoot = "${pkgs.nix.doc}/share/doc/nix/manual";
       networking.firewall.allowedTCPPorts = [ 80 ];
     };
 
@@ -62,35 +62,29 @@ in
 
   testScript =
     ''
-      startAll;
-
-      $proxy->waitForUnit("httpd");
-      $backend1->waitForUnit("httpd");
-      $backend2->waitForUnit("httpd");
-      $client->waitForUnit("network.target");
-
-      # With the back-ends up, the proxy should work.
-      $client->succeed("curl --fail http://proxy/");
-
-      $client->succeed("curl --fail http://proxy/server-status");
-
-      # Block the first back-end.
-      $backend1->block;
-
-      # The proxy should still work.
-      $client->succeed("curl --fail http://proxy/");
-
-      $client->succeed("curl --fail http://proxy/");
-
-      # Block the second back-end.
-      $backend2->block;
-
-      # Now the proxy should fail as well.
-      $client->fail("curl --fail http://proxy/");
-
-      # But if the second back-end comes back, the proxy should start
-      # working again.
-      $backend2->unblock;
-      $client->succeed("curl --fail http://proxy/");
+      start_all()
+
+      with subtest("Wait for units to start"):
+          proxy.wait_for_unit("httpd")
+          backend1.wait_for_unit("httpd")
+          backend2.wait_for_unit("httpd")
+          client.wait_for_unit("network.target")
+
+      with subtest("With the back-end up, the proxy should work"):
+          client.succeed("curl --fail http://proxy/")
+          client.succeed("curl --fail http://proxy/server-status")
+
+      with subtest("The proxy should still work with the first back-end blocked off"):
+          backend1.block()
+          client.succeed("curl --fail http://proxy/")
+          client.succeed("curl --fail http://proxy/")
+
+      with subtest("The proxy should fail when the second back-end is blocked"):
+          backend2.block()
+          client.fail("curl --fail http://proxy/")
+
+      with subtest("The proxy should start working again after second back-end comes back"):
+          backend2.unblock()
+          client.succeed("curl --fail http://proxy/")
     '';
 })
