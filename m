From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] doc/comment on functions
Date: Thu, 23 Apr 2020 00:09:12 +0000
Message-ID: <85827.patch.0e150a01b6e2@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/0e150a01b6e28fe2e349d242682ac757777dd679
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/resholve/resholve-package.nix        | 165 ++++++++++--------
 1 file changed, 93 insertions(+), 72 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
index 131cb7e7b9a1..4b0823a1d25b 100644
--- a/pkgs/development/misc/resholve/resholve-package.nix
+++ b/pkgs/development/misc/resholve/resholve-package.nix
@@ -4,91 +4,112 @@
 , src
 , version
 , passthru ? { }
-  # resholve-specific API
+  /* Each "solution" (k=v pair) describes one resholve invocation.
+   * See 'man resholve' for option details.
+   *
+   * Example:
+   * {
+   *   # name the script(s) for overrides & error messages
+   *   shortname = {
+   *     # required
+   *     # $out-relative paths to try resolving
+   *     scripts = [ "bin/shunit2" ];
+   *     # packages to resolve executables from
+   *     inputs = [ coreutils gnused gnugrep findutils ];
+   *     # path for shebang, or 'none' to omit shebang
+   *     interpreter = "${bash}/bin/bash";
+   *
+   *     # optional
+   *     # to translate fake/fix/keep directives, convert:
+   *     # - `key:value1;value2` to `key: [ value1 value2 ];`
+   *     # - `value` to `value = true;`
+   *     fake = { fake directives };
+   *     fix = { fix directives };
+   *     keep = { keep directives };
+   *     # file to inject before first code-line of script
+   *     prologue = file;
+   *     # file to inject after last code-line of script
+   *     epilogue = file;
+   *     # extra command-line flags passed to resholve; generally this API
+   *     # should align with what resholve supports, but flags may help if
+   *     # you need to override the version of resholve.
+   *     flags = [ ];
+   *   };
+   * }
+   */
 , solutions
-  /* not sure how to document the structure now :[
-    {
-      shortname = {
-        # required
-        # paths to try resolving
-        scripts = [ $out-relative paths ];
-        # packages to resolve executables from
-        inputs = [ packages ];
-        interpreter = "${bash}/bin/bash";
-
-        # optional
-        # see 'man resholve', but fake/fix/keep are mostly
-        # key: [list] mapped to key:value2;value2
-        fake = { fake directives };
-        fix = { fix directives };
-        keep = { keep directives };
-        # file to inject before first code-line of script
-        prologue = file;
-        # file to inject after last code-line of script
-        epilogue = file;
-        # extra command-line flags passed to resholve; generally the API here
-        # should align with what resholve supports, but flags is helpful if you
-        # need to override the version of resholve in use.
-        flags = [ ];
-      };
-    }*/
 , ...
 }@attrs:
 let
   inherit stdenv;
-  /*
-   * function doc TODO if this doesn't get slapped down
+  /* These functions break up the work of partially validating the
+   * 'solutions' attrset and massaging it into env/cli args.
+   *
+   * Note: some of the left-most args do not *have* to be passed as
+   * deep as they are, but I've done so to provide more error context
    */
-  nope =
-    path:
-    msg:
-    throw "${lib.concatStringsSep "." path}: ${msg}";
+
+  # for brevity / line length
   spaces = l: builtins.concatStringsSep " " l;
-  makeDirective = sol: env: n: v:
-    if builtins.isInt v then builtins.toString v
-    else if builtins.isString v then n
-    else if true == v then n
-    else if false == v then "" # omit!
-    else if null == v then "" # omit!
-    else if builtins.isList v then "${n}:${builtins.concatStringsSep ";" v}"
-    else nope [ sol env n ] "unexpected type '${builtins.typeOf v}'";
-  makeDirectives =
-    solution:
-    env:
-    v:
-    lib.mapAttrsToList (makeDirective solution env) v;
-  makeEnvVal = solution: env: v:
-    if env == "inputs" then lib.makeBinPath v
-    else if builtins.isString v then v
-    else if builtins.isList v then spaces v
-    else if builtins.isAttrs v then spaces (makeDirectives solution env v)
-    else nope [ solution env ] "type of '${v}' (${builtins.typeOf v})";
-  shellEnv =
-    solution:
-    env:
-    value:
+  semicolons = l: builtins.concatStringsSep ";" l;
+
+  /* Throw a fit with dotted attr path context */
+  nope = path: msg:
+    throw "${builtins.concatStringsSep "." path}: ${msg}";
+
+  /* Special-case directive value representations by type */
+  makeDirective = solution: env: name: val:
+    if builtins.isInt val then builtins.toString val
+    else if builtins.isString val then name
+    else if true == val then name
+    else if false == val then "" # omit!
+    else if null == val then "" # omit!
+    else if builtins.isList val then "${name}:${semicolons val}"
+    else nope [ solution env name ] "unexpected type: ${builtins.typeOf val}";
+
+  /* Build fake/fix/keep directives from Nix types */
+  makeDirectives = solution: env: val:
+    lib.mapAttrsToList (makeDirective solution env) val;
+
+  /* Special-case value representation by type/name */
+  makeEnvVal = solution: env: val:
+    if env == "inputs" then lib.makeBinPath val
+    else if builtins.isString val then val
+    else if builtins.isList val then spaces val
+    else if builtins.isAttrs val then spaces (makeDirectives solution env val)
+    else nope [ solution env ] "unexpected type: ${builtins.typeOf val}";
+
+  /* Shell-format each env value */
+  shellEnv = solution: env: value:
     lib.escapeShellArg (makeEnvVal solution env value);
+
+  /* Build a single ENV=val pair */
   makeEnv = solution: env: value:
     "RESHOLVE_${lib.toUpper env}=${shellEnv solution env value}";
-  scrub =
-    value:
+
+  /* Discard attrs claimed by makeArgs */
+  removeCliArgs = value:
     removeAttrs value [ "scripts" "flags" ];
+
+  /* Verify required arguments are present */
   validateSolution = { scripts, inputs, interpreter, ... }: true;
-  makeEnvs =
-    solution:
-    value:
-    lib.concatStringsSep " " (lib.mapAttrsToList (makeEnv solution) (scrub value));
-  makeArgs =
-    { flags ? [ ], scripts, ... }:
-    lib.concatStringsSep " " (flags ++ scripts);
-  makeInvocation =
-    solution:
-    value:
+
+  /* Pull out specific solution keys to build ENV=val pairs */
+  makeEnvs = solution: value:
+    spaces (lib.mapAttrsToList (makeEnv solution) (removeCliArgs value));
+
+  /* Pull out specific solution keys to build CLI argstring */
+  makeArgs = { flags ? [ ], scripts, ... }:
+    spaces (flags ++ scripts);
+
+  /* Build a single resholve invocation */
+  makeInvocation = solution: value:
     if validateSolution value then
       "${makeEnvs solution value} resholve --overwrite ${makeArgs value}"
     else throw "invalid solution"; # shouldn't trigger for now
-  makeCommands =
-    solutions:
+
+  /* Build resholve invocation for each solution. */
+  makeCommands = solutions:
     lib.mapAttrsToList makeInvocation solutions;
 
   self = (stdenv.mkDerivation ((removeAttrs attrs [ "solutions" ])
@@ -98,8 +119,8 @@ let
 
     #LOGLEVEL="INFO";
     preFixup = ''
-      pushd $out
-      ${lib.concatStringsSep "\n" (makeCommands solutions)}
+      pushd "$out"
+      ${builtins.concatStringsSep "\n" (makeCommands solutions)}
       popd
     '';
   }));
