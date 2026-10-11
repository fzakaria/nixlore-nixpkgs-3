From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/misc: add toCamelCase edge cases
Date: Sun, 11 Oct 2026 02:59:15 +0000
Message-ID: <572672.patch.9dd505a9443b@nixpkgs.nixlore.dev>
In-Reply-To: <572672@nixpkgs.nixlore.dev>
References: <572672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572672/commits/9dd505a9443bbb565e122f82177d0e4455c0c7cd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..962040f05c5a 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1278,8 +1278,41 @@ runTests {
     expected = "helloWorld";
   };
 
+  testToCamelCaseMultipleCapitals = {
+    expr = strings.toCamelCase "helloWORld";
+    expected = "helloWorld";
+  };
+
+  testToCamelCaseMultipleSeparators = {
+    expr = strings.toCamelCase "hello--_  _world";
+    expected = "helloWorld";
+  };
+
+  testToCamelCaseSeparatorCapitals = {
+    expr = strings.toCamelCase "hello-WORld";
+    expected = "helloWorld";
+  };
+
   testToCamelCasePath = testingThrow (strings.toCamelCase ./.);
 
+  # the remaining toCamelCase tests are for weird / buggy behavior. this may not
+  # be _good_ behavior, but we shouldn't change it by accident
+  testToCamelCaseStartCapitals = {
+    expr = strings.toCamelCase "HELLOworld";
+    expected = "helloworld";
+  };
+
+  # also weird behavior
+  testToCamelCaseStartSeparator = {
+    expr = strings.toCamelCase " helloworld";
+    expected = "Helloworld";
+  };
+
+  testToCamelCaseCapitalsSeparator = {
+    expr = strings.toCamelCase "hellO-world";
+    expected = "hellOWorld";
+  };
+
   testToInt = testAllTrue [
     # Naive
     (123 == toInt "123")
