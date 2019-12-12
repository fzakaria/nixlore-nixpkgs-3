From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Make behavior of `encodeGNUCommandLine` customizable
Date: Thu, 12 Dec 2019 00:32:24 +0000
Message-ID: <75539.patch.693096d28376@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539/commits/693096d283763ce71fcd2002d965c07546aaafda
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... based on feedback from @edolstra
---
 lib/cli.nix        | 30 +++++++++++++++++-------------
 lib/tests/misc.nix |  1 +
 2 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 23fab8ec9703..f3a81cb9e9c4 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -6,27 +6,31 @@
      boilerplate related to command-line construction for simple use cases.
 
      Example:
-       encodeGNUCommandLine { foo = "A"; bar = 1; baz = null; qux = true; v = true; }
+       encodeGNUCommandLine { } { foo = "A"; bar = 1; baz = null; qux = true; v = true; }
        => " --bar '1' --foo 'A' --qux -v"
   */
   encodeGNUCommandLine =
-    options:
-      let
-        render = key: value:
-          let
-            hyphenate =
-              k: if builtins.stringLength k == 1 then "-${k}" else "--${k}";
+    { renderKey ?
+        key: if builtins.stringLength key == 1 then "-${key}" else "--${key}"
 
-            renderOption = v: if v == null then "" else " ${hyphenate key} ${lib.escapeShellArg v}";
+    , renderOption ?
+        key: value:
+          if value == null
+          then ""
+          else " ${renderKey key} ${lib.escapeShellArg value}"
 
-            renderSwitch = if value then " ${hyphenate key}" else "";
+    , renderBool ? key: value: if value then " ${renderKey key}" else ""
 
-          in
+    , renderList ? key: value: lib.concatMapStrings renderOption value
+    }:
+    options:
+      let
+        render = key: value:
                  if builtins.isBool value
-            then renderSwitch
+            then renderBool key value
             else if builtins.isList value
-            then lib.concatMapStrings renderOption value
-            else renderOption value;
+            then renderList key value
+            else renderOption key value;
 
       in
         lib.concatStrings (lib.mapAttrsToList render options);
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index c0a48f472cce..021d0e88c919 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -444,6 +444,7 @@ runTests {
   testRenderOptions = {
     expr =
        encodeGNUCommandLine
+         { }
          { foo = "A";
 
            bar = 1;
