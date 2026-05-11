From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] replaceVarsWith: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:57 +0000
Message-ID: <519141.patch.06984733172a@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/06984733172a1d5833eb848db8d763b8c5bc949e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../replace-vars/replace-vars-with.nix        | 42 ++++++++++++-------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index 340c37186908..bb23521093a0 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -1,5 +1,25 @@
 { lib, stdenvNoCC }:
 
+let
+  inherit (lib)
+    attrNames
+    attrsToList
+    concatLists
+    concatStringsSep
+    defaultTo
+    escapeShellArg
+    filter
+    intersectAttrs
+    length
+    mapAttrsToList
+    ;
+  # We use `--replace-fail` instead of `--subst-var-by` so that if the thing isn't there, we fail.
+  subst-var-by = name: value: [
+    "--replace-fail"
+    (escapeShellArg "@${name}@")
+    (escapeShellArg (defaultTo "@${name}@" value))
+  ];
+in
 /**
   `replaceVarsWith` is a wrapper around the [bash function `substitute`](https://nixos.org/manual/nixpkgs/stable/#fun-substitute)
   in the stdenv. It allows for terse replacement of names in the specified path, while checking
@@ -57,24 +77,17 @@
 }@attrs:
 
 let
-  # We use `--replace-fail` instead of `--subst-var-by` so that if the thing isn't there, we fail.
-  subst-var-by = name: value: [
-    "--replace-fail"
-    (lib.escapeShellArg "@${name}@")
-    (lib.escapeShellArg (lib.defaultTo "@${name}@" value))
-  ];
-
-  substitutions = lib.concatLists (lib.mapAttrsToList subst-var-by replacements);
+  substitutions = concatLists (mapAttrsToList subst-var-by replacements);
 
   left-overs = map ({ name, ... }: name) (
-    builtins.filter ({ value, ... }: value == null) (lib.attrsToList replacements)
+    filter ({ value, ... }: value == null) (attrsToList replacements)
   );
 
   optionalAttrs =
-    if (builtins.intersectAttrs attrs forcedAttrs == { }) then
+    if (intersectAttrs attrs forcedAttrs == { }) then
       removeAttrs attrs [ "replacements" ]
     else
-      throw "Passing any of ${builtins.concatStringsSep ", " (builtins.attrNames forcedAttrs)} to replaceVarsWith is not supported.";
+      throw "Passing any of ${concatStringsSep ", " (attrNames forcedAttrs)} to replaceVarsWith is not supported.";
 
   forcedAttrs = {
     doCheck = true;
@@ -93,7 +106,7 @@ let
           mkdir -p $out/$dir
       fi
 
-      substitute "$src" "$target" ${lib.concatStringsSep " " substitutions}
+      substitute "$src" "$target" ${concatStringsSep " " substitutions}
 
       if test -n "$isExecutable"; then
           chmod +x $target
@@ -105,9 +118,8 @@ let
     # Look for Nix identifiers surrounded by `@` that aren't substituted.
     checkPhase =
       let
-        lookahead =
-          if builtins.length left-overs == 0 then "" else "(?!${builtins.concatStringsSep "|" left-overs}@)";
-        regex = lib.escapeShellArg "@${lookahead}[a-zA-Z_][0-9A-Za-z_'-]*@";
+        lookahead = if length left-overs == 0 then "" else "(?!${concatStringsSep "|" left-overs}@)";
+        regex = escapeShellArg "@${lookahead}[a-zA-Z_][0-9A-Za-z_'-]*@";
       in
       ''
         runHook preCheck
