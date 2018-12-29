From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Declarative wrappers
Date: Sat, 29 Dec 2018 15:56:16 +0000
Message-ID: <53046.patch.2af9e0b0a6a2@nixpkgs.nixlore.dev>
In-Reply-To: <53046@nixpkgs.nixlore.dev>
References: <53046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53046/commits/2af9e0b0a6a21d07ec5218fbefed4a1b12d5d274
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds library functions and a setup hook for creating wrappers declaratively.
---
 lib/default.nix                               |   3 +
 lib/tests/misc.nix                            | 108 ++++++++
 lib/wrappers.nix                              | 250 ++++++++++++++++++
 .../setup-hooks/make-declarative-wrapper.sh   |   9 +
 pkgs/top-level/all-packages.nix               |  17 +-
 pkgs/top-level/python-packages.nix            |   8 +
 6 files changed, 393 insertions(+), 2 deletions(-)
 create mode 100644 lib/wrappers.nix
 create mode 100644 pkgs/build-support/setup-hooks/make-declarative-wrapper.sh

diff --git a/lib/default.nix b/lib/default.nix
index e4e3e7d325a4..93bcda0b7c32 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -43,6 +43,9 @@ let
     generators = callLibs ./generators.nix;
     misc = callLibs ./deprecated.nix;
 
+    # declarative wrappers
+    wrappers = callLibs ./wrappers.nix;
+
     # domain-specific
     fetchers = callLibs ./fetchers.nix;
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1604fbb39cbb..fc670e1236f4 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -401,6 +401,114 @@ runTests {
     expected  = "«foo»";
   };
 
+# WRAPPERS
+
+  testSetSingleValue = {
+    expr = wrappers.set "VARIABLE" {
+      value = "foo";
+    };
+    expected = "--set VARIABLE foo";
+  };
+
+  testSetListOfValues = {
+    expr = wrappers.set "VARIABLE" {
+      value = [ "foo" "bar" ];
+      valueModifier = makeBinPath;
+    };
+    expected = "--set VARIABLE foo/bin:bar/bin";
+  };
+
+  testUnset = {
+    expr = wrappers.unset "VARIABLE" { };
+    expected = "--unset VARIABLE";
+  };
+
+  testPrefix = {
+    expr = wrappers.prefix ":" "VARIABLE" {
+      value = [ "foo" "bar" ];
+      valueModifier = makeBinPath;
+    };
+    expected = "--prefix VARIABLE : foo/bin:bar/bin";
+  };
+
+  testOverwrite = {
+    expr = wrappers.overwrite { value = 5; foo = "bar"; } { value = 10; };
+    expected = { value = 10; };
+  };
+
+#   testDiscard = {
+#     expr = wrappers.discard {};
+#   };
+
+  testGenerateMakeWrapperArgs = {
+    expr = wrappers.generateMakeWrapperArgs {
+      argv0 = "foo";
+      flags = [ "--verbose" ];
+      vars = {
+        VARIABLE = {
+          value = "foo";
+          action = wrappers.set;
+        };
+      };
+    };
+    expected = [
+      "--argv0 foo"
+      "--add-flags --verbose" # TODO
+      "--set VARIABLE foo"
+    ];
+  };
+
+  testGenerateMakeWrapperArgsNoWrapper = {
+    expr = wrappers.generateMakeWrapperArgs { };
+    expected = [];
+  };
+
+  /* Test generating a wrapper where we don't set a value for an environment variable.
+  In that case we expected the wrapper to be created without mentioning that variable.
+
+  This represents e.g. merging the defaults with passed-in values.
+  */
+  testGenerateMakeWrapperArgsWithoutValue = {
+    expr = wrappers.generateMakeWrapperArgs {
+      argv0 = "foo";
+      flags = [ "--verbose" ];
+      vars = {
+        VARIABLE = {
+          action = wrappers.set;
+        };
+      };
+    };
+    expected = [
+      "--argv0 foo"
+      "--add-flags --verbose" # TODO
+    ];
+  };
+
+  testMakeWrapperCallNoWrapper = {
+    expr = wrappers.makeWrapperCall "$out/bin" { };
+    expected = "";
+  };
+
+  testMakeWrapperCallSpecificExecutable = {
+    expr = wrappers.makeWrapperCall "$out/bin/foo" {
+      argv0 = "foo";
+      flags = [ "--verbose" ];
+      vars = {
+        VARIABLE = {
+          value = "foo";
+          action = wrappers.set;
+        };
+      };
+    };
+    expected = "find $out/bin/foo -type f -executable -exec sh -c 'wrapProgram \"$0\" --argv0 foo --add-flags --verbose --set VARIABLE foo' {} \\;";
+  };
+
+  testMakeWrapperCallPath = {
+    expr = wrappers.makeWrapperCall "$out/bin" {
+      flags = [ "--verbose" ];
+    };
+    expected = "find $out/bin -type f -executable -exec sh -c 'wrapProgram \"$0\" --add-flags --verbose' {} \\;";
+  };
 
 # MISC
 
diff --git a/lib/wrappers.nix b/lib/wrappers.nix
new file mode 100644
index 000000000000..f841dc43dacb
--- /dev/null
+++ b/lib/wrappers.nix
@@ -0,0 +1,250 @@
+{ lib }:
+/* Operations on or within declarative wrappers.
+
+
+A declarative wrapper defines how a wrapper should look. Its an attribute set
+and its attributes represent the arguments passed on to `makeWrapper`.
+
+- `source`          : Wrap program located at `source` to new location. When specified, use `makeWrapper`, otherwise, `wrapProgram`.
+- `argv0`           : Set name of executed process.
+- `vars`            : Environment variables.
+
+It is defined as an attribute set where each value represents an environment value.
+
+For each environment variable, one can define:
+- `value`           : Value of the environment variable. String or list of strings.
+- `valueModifier`   : Function that is applied to `value`. Function.
+- `action`          : What to do when creating a wrapper. E.g. whether the value should be set, unset, appended or prepended. Function.
+- `onMerge`         : What should happen in case of a wrapper merge. Function.
+
+Example of a declarative wrapper:
+
+  with lib.wrappers; with python.pkgs;
+
+  wrapper1 = {
+    flags = [ "--verbose" ];
+    vars = {
+      PYTHONPATH = {
+        value = [ networkx numpy ];
+        valueModifier = makePythonPath;
+#         action = set;
+        onMerge = overwrite;
+      };
+      PATH = {
+        value = [ graphviz ];
+        valueModifier = makeBinPath;
+#         action = prefix ":";
+        onMerge = append;
+#         sep = ":";
+      };
+    };
+  };
+
+
+This wrapper sets `PYTHONPATH` and prefixes `PATH`.
+
+Consider also a second wrapper:
+
+  wrapper2 = {
+    run = [ ];
+    vars =
+      PYTHONPATH = {
+        value = [ scipy ];
+        onMerge = append;
+      };
+    };
+  };
+
+This wrapper also defines `PYTHONPATH`.
+
+These two wrappers can be merged using the `merge` function. E.g., the first wrapper
+can be updated with the second one:
+
+  result = merge wrapper1 wrapper2;
+
+On a merge, the `onMerge` attribute of the environment variable of the second
+wrapper determines what happens. That means, in this case,
+
+  result = {
+    flags = [ "--verbose" ];
+    vars = {
+      PYTHONPATH = {
+        value = [ networkx numpy scipy ];
+        valueModifier = python.pkgs.makePythonPath;
+        action = set;
+        onMerge = append;
+      };
+      PATH = {
+        value = [ graphviz ];
+        valueModifier = makeBinPath;
+        action = prefix ":";
+        onMerge = append;
+        sep = ":";
+      };
+    };
+  };
+
+
+*/
+
+with lib;
+
+let
+
+  hasEqualRequiredAttrs = a: b: let
+    # Attributes to check for
+    attrsRequiredEqual = [ "action" "extension" "sep" "valueModifier" "onMerge" ];
+    # Check whether they are equal, in case they exist in `a`.
+    assertEqualAttrValue = attr: a:  b: a.${attr} == b.${attr};
+  in all (map assertEqualAttrValue attrsRequiredEqual);
+
+  /* Compute the actual value of an environment variable.
+
+  A `valueModifier` is needed in case `attrs.value` is a list.
+  */
+  computeValue = attrs:
+    if isList attrs.value then attrs.valueModifier attrs.value
+    else (attrs.valueModifier or (x: x)) attrs.value;
+
+in rec {
+
+  /* Merge two declarative wrappers.
+  */
+  merge = a: b: let
+    merge_var = envvar: _: b.${envvar}.onMerge a.${envvar} (b.${envvar} or {});
+  in a // (mapAttrs merge_var b);
+
+
+  /* Merge two declarative wrappers using `rules`.
+
+  */
+
+#   mergeUsing = rules: a: b:
+
+
+  /* Merge two declarative wrappers using the default rules.*/
+#   mergeUsingDefaults = mergeUsing defaults;
+
+  /* Generate a list with arguments passed on to `makeWrapper`.*/
+  generateMakeWrapperArgs = wrapper: let
+    addVars = var: attrs: let
+      shouldGenerate = attrs?action && (attrs?value || attrs.action == unset);
+    in [] ++ optional shouldGenerate (attrs.action var attrs);
+  in []
+    ++ optional (hasAttr "argv0" wrapper) "--argv0 ${wrapper.argv0}"
+    ++ optional (hasAttr "run" wrapper) "--run ${concatStringsSep " " wrapper.run}"
+    ++ optional (hasAttr "flags" wrapper) "--add-flags ${concatStringsSep " " wrapper.flags}"
+    ++ optionals (hasAttr "vars" wrapper) (flatten (mapAttrsToList addVars wrapper.vars));
+
+  /* Generate the call(s) to `makeWrapper` or `wrapProgram`.
+
+  Given a wrapper destination, and the wrapper requirements, this function generates
+  the invocations for generating a wrapper.
+
+  We need to support the following cases:
+  - a specific executable, e.g. "bin/git". This will invoke `wrapProgram` exactly once.
+  - a path containing executable, e.g. "bin". This may invoke `wrapProgram` several times.
+  - a specific executable along with a source path. This will invoke `makeWrapper` exactly once.
+
+  Furthermore, multiple outputs need to be considered.
+
+  */
+  makeWrapperCall = dest: wrapper: let
+    empty = list: (length list) == 0;
+    argsList = generateMakeWrapperArgs wrapper;
+    args = concatStringsSep " " argsList;
+  in if (!(empty argsList) || wrapper?source) then
+    if wrapper?source then "makeWrapper ${wrapper.source} ${dest} ${args}"
+    else "find ${dest} -type f -executable -exec sh -c 'wrapProgram \"$0\" ${args}' {} \\;"
+  else "";
+
+
+  /* The following are functions for merging wrapper attributes.*/
+
+  /* Overwrite the first with the second. */
+  overwrite = a: b: b;
+
+  /* Discard the second. */
+  discard = a: b: a;
+
+  /* Append the first with the second.
+
+  Note this only makes sense when the environment variable represents a list.
+  */
+  append = a: b:
+    assert hasEqualRequiredAttrs a b;
+    b // a.value ++ b.value;
+
+  /* Prepend the first with the second.
+
+  Note this only makes sense when the environment variable represents a list.
+  */
+  prepend = a: b:
+    assert hasEqualRequiredAttrs a b;
+    b // a.value ++ b.value;
+
+  /* Throw a message when attempting to merge. */
+  raise = msg: a: b: throw msg;
+
+
+  /* The following functions create, given the environment variable name and its attributes,
+  a string that is used in the actual wrapper.
+  */
+
+  /* Set an environment variable.
+  */
+  set = envvar: attrs: "--set ${envvar} ${computeValue attrs}";
+
+  /* Unset an environment variable.
+  */
+  unset = envvar: attrs: "--unset ${envvar}";
+
+  /* Prefix an environment variable.
+  */
+  prefix = sep: envvar: attrs: "--prefix ${envvar} ${sep} ${computeValue attrs}";
+
+  /* Suffix an environment variable.
+  */
+  suffix = sep: envvar: attrs: "--suffix ${envvar} ${sep} ${computeValue attrs}";
+
+
+  /* The following are default values used throughout Nixpkgs */
+  defaults = {
+    LD_LIBRARY_PATH = {
+      action = set;
+      onMerge = prepend;
+      valueModifier = makeLibraryPath;
+    };
+    JAVA_HOME = {
+      action = set;
+    };
+    LUA_PATH = {
+      action = set;
+      onMerge = prepend;
+    };
+    PERL5LIB = {
+      action = set;
+      onMerge = prepend;
+      valueModifier = makeFullPerlPath;
+    };
+    PYTHONHOME = {
+      action = set;
+#       onMerge = raise "Cannot change PYTHONHOME as it will result in breakage.";
+    };
+#     PYTHONPATH = {
+#       action = set;
+#       onMerge = prepend;
+#     };
+    PATH = {
+      action = prefix ":";
+      onMerge = prepend;
+      valueModifier = makeBinPath;
+    };
+    XDG_DATA_DIRS = {
+      action = prefix ":";
+      onMerge = prepend;
+      valueModifier = drvs: makeSearchPath "share" ":" drvs;
+    };
+  };
+
+}
\ No newline at end of file
diff --git a/pkgs/build-support/setup-hooks/make-declarative-wrapper.sh b/pkgs/build-support/setup-hooks/make-declarative-wrapper.sh
new file mode 100644
index 000000000000..1741d04aea26
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/make-declarative-wrapper.sh
@@ -0,0 +1,9 @@
+preFixupPhases+=" makeDeclarativeWrapperPhase"
+
+makeDeclarativeWrapperPhase() {
+    runHook preMakeDeclarativeWrapper
+    echo "Creating a declarative wrapper by evaluating: ${makeWrapperCalls}"
+    export -f assertExecutable makeWrapper wrapProgram
+    eval ${makeWrapperCalls}
+    runHook postMakeDeclarativeWrapper
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d7cbf38025c..13b40e95800b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -94,6 +94,13 @@ in
 
   ### BUILD SUPPORT
 
+  addWrappers = drv: wrappers: let
+    makeWrapperCalls = lib.concatStringsSep "; " (lib.mapAttrsToList lib.wrappers.makeWrapperCall wrappers);
+  in drv.overrideAttrs(oldAttrs: {
+      inherit makeWrapperCalls;
+      nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [ makeDeclarativeWrapper ];
+  });
+
   autoreconfHook = makeSetupHook
     { deps = [ autoconf automake gettext libtool ]; }
     ../build-support/setup-hooks/autoreconf.sh;
@@ -357,8 +364,14 @@ in
       inherit contents compressor prepend;
     };
 
-  makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = pkgs.runtimeShell; }; }
-                              ../build-support/setup-hooks/make-wrapper.sh;
+  makeDeclarativeWrapper = makeSetupHook {
+    deps = [ makeWrapper ];
+  } ../build-support/setup-hooks/make-declarative-wrapper.sh;
+
+  makeWrapper = makeSetupHook {
+    deps = [ dieHook ];
+    substitutions = { shell = pkgs.runtimeShell; };
+  } ../build-support/setup-hooks/make-wrapper.sh;
 
   makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? false }:
     callPackage ../build-support/kernel/modules-closure.nix {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7a22f94b53a..78cc19bd576e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -125,6 +125,14 @@ let
       };
     });
 
+
+  # Default values for when generating wrappers.
+  wrapperDefaults.PYTHONPATH = {
+    valueModifier = makePythonPath;
+      action = lib.wrappers.set;
+      onMerge = lib.wrappers.prepend;
+  };
+
   disabledIf = x: drv:
     if x then throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}" else drv;
 
