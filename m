From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/generators: put more information in toPretty lambdas
Date: Tue, 06 Jun 2017 21:07:06 +0000
Message-ID: <26433.patch.58d7297b567b@nixpkgs.nixlore.dev>
In-Reply-To: <26433@nixpkgs.nixlore.dev>
References: <26433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26433/commits/58d7297b567b4b47e92bd291f468c74874f7edd1
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `builtins.functionArgs` we can get some information if the first argument
is an attrset and whether the contained fields have default values. Encode that
into the pretty-printed lambda.
---
 lib/generators.nix | 9 +++++++--
 lib/tests/misc.nix | 2 ++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 0e5ce864356a..4419c3c88917 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -91,7 +91,6 @@ rec {
     */
   toYAML = {}@args: toJSON args;
 
-  # TODO we need some kind of pattern matching sometimes
   /* Pretty print a value, akin to `builtins.trace`.
     * Should probably be a builtin as well.
     */
@@ -105,7 +104,13 @@ rec {
     else if isBool     v then (if v == true then "true" else "false")
     else if isString   v then "\"" + v + "\""
     else if null ==    v then "null"
-    else if isFunction v then "<λ>"
+    else if isFunction v then
+      let fna = functionArgs v;
+          showFnas = concatStringsSep "," (libAttr.mapAttrsToList
+                       (name: hasDefVal: if hasDefVal then "(${name})" else name)
+                       fna);
+      in if fna == {}    then "<λ>"
+                         else "<λ:{${showFnas}}>"
     else if isList     v then "[ "
         + libStr.concatMapStringsSep " " (toPretty args) v
       + " ]"
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 41ab339c8c81..c56f8cb8e768 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -292,6 +292,7 @@ runTests {
       string = "fnord";
       null_ = null;
       function = x: x;
+      functionArgs = { arg ? 4, foo }: arg;
       list = [ 3 4 function [ false ] ];
       attrs = { foo = null; "foo bar" = "baz"; };
       drv = derivation { name = "test"; system = builtins.currentSystem; };
@@ -302,6 +303,7 @@ runTests {
       string = "\"fnord\"";
       null_ = "null";
       function = "<λ>";
+      functionArgs = "<λ:{(arg),foo}>";
       list = "[ 3 4 ${function} [ false ] ]";
       attrs = "{ \"foo\" = null; \"foo bar\" = \"baz\"; }";
       drv = "<δ>";
