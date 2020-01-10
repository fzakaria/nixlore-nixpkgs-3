From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/tests: add test for addToPassthru
Date: Fri, 10 Jan 2020 19:52:30 +0000
Message-ID: <77466.patch.c2c491a4bba7@nixpkgs.nixlore.dev>
In-Reply-To: <77466@nixpkgs.nixlore.dev>
References: <77466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77466/commits/c2c491a4bba77736e974c9e50718a911f7aa2084
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e47b48b5017d..7f2628543352 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -441,7 +441,10 @@ runTests {
     expected  = "«foo»";
   };
 
-  testRenderOptions = {
+
+# CLI
+
+  testEncodeGNUCommandLine = {
     expr =
        encodeGNUCommandLine
          { }
@@ -462,4 +465,28 @@ runTests {
 
     expected = "'-X' 'PUT' '--data' '{\"id\":0}' '--retry' '3' '--url' 'https://example.com/foo' '--url' 'https://example.com/bar' '--verbose'";
   };
+
+
+# CUSTOMISATION
+
+  testAddToPassthru = {
+    expr =
+      let
+        attrs = {
+          name = "abc";
+          passthru = { x = 41; };
+        };
+        drv = attrs // { overrideAttrs = f: attrs // f attrs; };
+      in addToPassthru
+        { name = "foo"; value = "bar"; }
+        drv;
+    expected = {
+      name = "abc";
+      passthru = {
+        x = 41;
+        foo = "bar";
+      };
+    };
+  };
+
 }
