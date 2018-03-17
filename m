From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] stdenv/generic/check-meta: rewrite type checking code
Date: Sat, 17 Mar 2018 15:20:13 +0000
Message-ID: <37252.patch.4812142d7f33@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/4812142d7f331605a51f6d2c05b0b0708e2dc3dd
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous code used some ad-hoc attribute enumeration to check for missing
fields and did not really type check the attributes, because it used `t.check`
from the module system types, which only does shallow checks for nested types,
e.g. just `builtins.isList` for (listOf strings).

This new version uses `types-simple` to recursively check every attribute,
outputting accurate information for type errors in nested fields, e.g.:

Package ‘hello-2.10’ in … has an invalid meta attrset:
maintainers.1.email should be: string
but is: null

When we set
meta.maintainers [ eelco foobar ];
in `hello/default.nix` and foobar is defined as
{ name = "foobar"; email = null; };
in `maintainers-list.nix`.

The path accurately pins down where the type check failed:
In the `maintainers` field, the second element of the list (counting from 0)
and the field email in that element.

Further work: If an unsupported meta field is used, the type error will print
the complete type of the meta product, which is quite big. The type error should
show a diff of the problematic fields in that case.
This is possible but not yet integrated into the type checking logic.
---
 pkgs/stdenv/generic/check-meta.nix | 101 +++++++++++++++++------------
 1 file changed, 60 insertions(+), 41 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 4774d7602437..7ae22a7a4030 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -133,45 +133,61 @@ let
         else throw;
     in handler msg;
 
-
-  metaTypes = with lib.types; rec {
-    # These keys are documented
-    description = str;
-    longDescription = str;
-    branch = str;
-    homepage = either (listOf str) str;
-    downloadPage = str;
-    license = either (listOf lib.types.attrs) (either lib.types.attrs str);
-    maintainers = listOf (attrsOf str);
-    priority = int;
-    platforms = listOf (either str lib.systems.parsed.types.system);
-    hydraPlatforms = listOf str;
-    broken = bool;
-
-    # Weirder stuff that doesn't appear in the documentation?
-    knownVulnerabilities = listOf str;
-    name = str;
-    version = str;
-    tag = str;
-    updateWalker = bool;
-    executables = listOf str;
-    outputsToInstall = listOf str;
-    position = str;
-    available = bool;
-    repositories = attrsOf str;
-    isBuildPythonPackage = platforms;
-    schedulingPriority = int;
-    downloadURLRegexp = str;
-    isFcitxEngine = bool;
-    isIbusEngine = bool;
-    isGutenprint = bool;
-  };
-
-  checkMetaAttr = k: v:
-    if metaTypes?${k} then
-      if metaTypes.${k}.check v then null else "key '${k}' has a value ${toString v} of an invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"
-    else "key '${k}' is unrecognized; expected one of: \n\t      [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
-  checkMeta = meta: if shouldCheckMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
+  metaType = with lib.types-simple;
+    let
+      # TODO: use the types from lib/systems/parse.nix
+      # any should be lib.systems.parsed.types.system
+      system = any;
+      platform = union [ string any ];
+
+    in productOpt {
+      req = {};
+      opt = {
+        # These keys are documented
+        description = string;
+        homepage = union [ (list string) string ];
+        longDescription = string;
+        branch = string;
+        downloadPage = string;
+        license = union [ (list string) (attrs string) (list (attrs string)) string ];
+        maintainers = list (productOpt {
+          req = {
+            name = string;
+            email = string;
+          };
+          opt = {
+            github = string;
+          };
+        });
+        priority = int;
+        platforms = list platform;
+        hydraPlatforms = list platform;
+        broken = bool;
+
+        # Weirder stuff that doesn't appear in the documentation?
+        knownVulnerabilities = list string;
+        name = string;
+        version = string;
+        tag = string;
+        updateWalker = bool;
+        executables = list string;
+        outputsToInstall = list string;
+        position = string;
+        available = bool;
+        repositories = attrs string;
+        isBuildPythonPackage = list platform;
+        schedulingPriority = int;
+        downloadURLRegexp = string;
+        isFcitxEngine = bool;
+        isIbusEngine = bool;
+        isGutenprint = bool;
+      };
+    };
+
+  checkMeta = meta:
+    if shouldCheckMeta
+    then lib.types-simple.checkType metaType meta
+    else {};
 
   checkPlatform = attrs: let
       raw = attrs.meta.platforms;
@@ -195,8 +211,11 @@ let
       { valid = false; reason = "broken"; errormsg = "is not supported on ‘${hostPlatform.config}’"; }
     else if !(hasAllowedInsecure attrs) then
       { valid = false; reason = "insecure"; errormsg = "is marked as insecure"; }
-    else let res = checkMeta (attrs.meta or {}); in if res != [] then
-      { valid = false; reason = "unknown-meta"; errormsg = "has an invalid meta attrset:${lib.concatMapStrings (x: "\n\t - " + x) res}"; }
+    else let res = checkMeta (attrs.meta or {}); in if res != {} then
+      { valid = false; reason = "unknown-meta"; errormsg = ''
+          has an invalid meta attrset:
+          ${lib.types-simple.prettyPrintErrors res}
+        ''; }
     else { valid = true; };
 
   assertValidity = attrs: let
