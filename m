From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] resholve: 0.1.1 -> 0.2.0-1
Date: Thu, 23 Apr 2020 00:09:03 +0000
Message-ID: <85827.patch.d36bb7dab6f1@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/d36bb7dab6f1bfaef2064f73114db3546940e2db
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rewrote the Nix API to support multiple resholve invocations with
different settings.
---
 .../misc/resholve/resholve-package.nix        | 123 ++++++++++++------
 pkgs/development/misc/resholve/resholve.nix   |   4 +-
 2 files changed, 87 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
index 6f272179ab83..131cb7e7b9a1 100644
--- a/pkgs/development/misc/resholve/resholve-package.nix
+++ b/pkgs/development/misc/resholve/resholve-package.nix
@@ -5,54 +5,101 @@
 , version
 , passthru ? { }
   # resholve-specific API
-  # paths to try resolving
-, scripts
-  # packages to resolve executables from
-, inputs
-, interpreter
-  # see resholve docs for semantics, but fake/fix/keep are all
-  # key: [list] mapped to key:value2;value2
-, fake ? { }
-, fix ? { }
-, keep ? { }
-  # file to inject before first code-line of script
-, prologue ? false
-  # file to inject after last code-line of script
-, epilogue ? false
-  # extra command-line flags passed to resholve; generally the API here
-  # should align with what resholve supports, but flags is helpful if you
-  # need to override the version of resholve in use.
-, flags ? [ ]
+, solutions
+  /* not sure how to document the structure now :[
+    {
+      shortname = {
+        # required
+        # paths to try resolving
+        scripts = [ $out-relative paths ];
+        # packages to resolve executables from
+        inputs = [ packages ];
+        interpreter = "${bash}/bin/bash";
+
+        # optional
+        # see 'man resholve', but fake/fix/keep are mostly
+        # key: [list] mapped to key:value2;value2
+        fake = { fake directives };
+        fix = { fix directives };
+        keep = { keep directives };
+        # file to inject before first code-line of script
+        prologue = file;
+        # file to inject after last code-line of script
+        epilogue = file;
+        # extra command-line flags passed to resholve; generally the API here
+        # should align with what resholve supports, but flags is helpful if you
+        # need to override the version of resholve in use.
+        flags = [ ];
+      };
+    }*/
 , ...
 }@attrs:
 let
   inherit stdenv;
-  self = (stdenv.mkDerivation ((removeAttrs attrs [ "scripts" "inputs" "interpreter" "fake" "fix" "keep" "prologue" "epilogue" "flags" ])
+  /*
+   * function doc TODO if this doesn't get slapped down
+   */
+  nope =
+    path:
+    msg:
+    throw "${lib.concatStringsSep "." path}: ${msg}";
+  spaces = l: builtins.concatStringsSep " " l;
+  makeDirective = sol: env: n: v:
+    if builtins.isInt v then builtins.toString v
+    else if builtins.isString v then n
+    else if true == v then n
+    else if false == v then "" # omit!
+    else if null == v then "" # omit!
+    else if builtins.isList v then "${n}:${builtins.concatStringsSep ";" v}"
+    else nope [ sol env n ] "unexpected type '${builtins.typeOf v}'";
+  makeDirectives =
+    solution:
+    env:
+    v:
+    lib.mapAttrsToList (makeDirective solution env) v;
+  makeEnvVal = solution: env: v:
+    if env == "inputs" then lib.makeBinPath v
+    else if builtins.isString v then v
+    else if builtins.isList v then spaces v
+    else if builtins.isAttrs v then spaces (makeDirectives solution env v)
+    else nope [ solution env ] "type of '${v}' (${builtins.typeOf v})";
+  shellEnv =
+    solution:
+    env:
+    value:
+    lib.escapeShellArg (makeEnvVal solution env value);
+  makeEnv = solution: env: value:
+    "RESHOLVE_${lib.toUpper env}=${shellEnv solution env value}";
+  scrub =
+    value:
+    removeAttrs value [ "scripts" "flags" ];
+  validateSolution = { scripts, inputs, interpreter, ... }: true;
+  makeEnvs =
+    solution:
+    value:
+    lib.concatStringsSep " " (lib.mapAttrsToList (makeEnv solution) (scrub value));
+  makeArgs =
+    { flags ? [ ], scripts, ... }:
+    lib.concatStringsSep " " (flags ++ scripts);
+  makeInvocation =
+    solution:
+    value:
+    if validateSolution value then
+      "${makeEnvs solution value} resholve --overwrite ${makeArgs value}"
+    else throw "invalid solution"; # shouldn't trigger for now
+  makeCommands =
+    solutions:
+    lib.mapAttrsToList makeInvocation solutions;
+
+  self = (stdenv.mkDerivation ((removeAttrs attrs [ "solutions" ])
     // {
     inherit pname version src;
     buildInputs = [ resholve ];
-    RESHOLVE_PATH = "${lib.makeBinPath inputs}";
-    RESHOLVE_INTERPRETER = interpreter;
-    RESHOLVE_FAKE =
-      toString (lib.mapAttrsToList (name: value: map (y: name + ":" + y) value) fake);
-    RESHOLVE_FIX =
-      toString (lib.mapAttrsToList (name: value: if (!builtins.isList value || builtins.length value == 0) then name else (map (y: name + ":" + y) value)) fix);
-    RESHOLVE_KEEP =
-      toString (lib.mapAttrsToList (name: value: if (!builtins.isList value || builtins.length value == 0) then name else (map (y: name + ":" + y) value)) keep);
-    RESHOLVE_PROLOGUE = stdenv.lib.optionalString prologue prologue;
-    RESHOLVE_EPILOGUE = stdenv.lib.optionalString epilogue epilogue;
+
     #LOGLEVEL="INFO";
-    # intentionally not stripping RESHOLVE_PATH or
-    # RESHOLVE_INTERPRETER even empty; required arguments.
     preFixup = ''
-      for resholve_env_var in RESHOLVE_FAKE RESHOLVE_FIX RESHOLVE_KEEP RESHOLVE_PROLOGUE RESHOLVE_EPILOGUE; do
-        real_var="''${!resholve_env_var}"
-        if [[ -z "$real_var" ]]; then
-          unset -v $resholve_env_var
-        fi
-      done
       pushd $out
-      resholve --overwrite ${toString (flags ++ scripts)}
+      ${lib.concatStringsSep "\n" (makeCommands solutions)}
       popd
     '';
   }));
diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index f4d165e3d773..28bf1e7af14b 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -11,12 +11,12 @@
 , doCheck ? true
 }:
 let
-  version = "0.1.1";
+  version = "0.2.0-1";
   rSrc = fetchFromGitHub {
     owner = "abathur";
     repo = "resholve";
     rev = "v${version}";
-    hash = "sha256-G3OMPgG7ZyiFX1GqamXJBjdqmylrGueZNAytlgl/rCg=";
+    hash = "sha256-UncAz/dQjxsJcYC52sNT1R2Wl2X605TbyFe70e2APCk=";
   };
   deps = callPackage ./deps.nix {
     /*
