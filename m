From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/nginx-sso: add subtests for each assertion
Date: Sun, 24 Nov 2019 19:44:08 +0000
Message-ID: <74072.patch.495b0b581c53@nixpkgs.nixlore.dev>
In-Reply-To: <74072@nixpkgs.nixlore.dev>
References: <74072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74072/commits/495b0b581c53cc36e788a1345963f5b1427deabd
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx-sso.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/nginx-sso.nix b/nixos/tests/nginx-sso.nix
index 067f196b16bf..8834fc31c387 100644
--- a/nixos/tests/nginx-sso.nix
+++ b/nixos/tests/nginx-sso.nix
@@ -32,15 +32,17 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.wait_for_unit("nginx-sso.service")
     machine.wait_for_open_port(8080)
 
-    # No valid user -> 401.
-    machine.fail("curl -sSf http://localhost:8080/auth")
-
-    # Valid user but no matching ACL -> 403.
-    machine.fail("curl -sSf -H 'Authorization: Token MyToken' http://localhost:8080/auth")
-
-    # Valid user and matching ACL -> 200.
-    machine.succeed(
-        "curl -sSf -H 'Authorization: Token MyToken' -H 'X-Application: MyApp' http://localhost:8080/auth"
-    )
+    with subtest("No valid user -> 401"):
+        machine.fail("curl -sSf http://localhost:8080/auth")
+
+    with subtest("Valid user but no matching ACL -> 403"):
+        machine.fail(
+            "curl -sSf -H 'Authorization: Token MyToken' http://localhost:8080/auth"
+        )
+
+    with subtest("Valid user and matching ACL -> 200"):
+        machine.succeed(
+            "curl -sSf -H 'Authorization: Token MyToken' -H 'X-Application: MyApp' http://localhost:8080/auth"
+        )
   '';
 })
