From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python: propagate makeWrapper arguments
Date: Tue, 24 Mar 2020 21:57:22 +0000
Message-ID: <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
In-Reply-To: <83321@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321/commits/af1c62d52aa7aeee7217c1fae87039261740dce6
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python libraries that have runtime dependencies, like Qt and GTK
libraries, are currently not working. These are not included in
the interpreter wrapper and no mechanism exist to do so automatically.

This commit adds a `nix-support/make-wrapper-args` file that stores
the makeWrapper arguments of a python derivation (created with
buildPythonPackage). The arguments are loaded from python.buildEnv
when creating the Python environment and passed to the makeWrapper
invocation.
---
 .../interpreters/python/default.nix           |  3 +-
 .../interpreters/python/hooks/default.nix     |  6 ++++
 .../python/hooks/propagate-wrapper-args.sh    | 33 +++++++++++++++++++
 .../python/mk-python-derivation.nix           |  2 ++
 .../interpreters/python/wrapper.nix           | 21 +++++++++---
 pkgs/top-level/python-packages.nix            |  1 +
 6 files changed, 60 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 773e365889b3..0fa2ed2bd398 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -34,7 +34,8 @@ with pkgs;
         isPyPy = lib.hasInfix "pypy" interpreter;
 
         buildEnv = callPackage ./wrapper.nix { python = self; inherit (pythonPackages) requiredPythonModules; };
-        withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages;};
+        withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages; };
+
         pkgs = pythonPackages;
         interpreter = "${self}/bin/${executable}";
         inherit executable implementation libPrefix pythonVersion sitePackages;
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d14eb9cbb09d..9e670caca5f4 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -63,6 +63,12 @@ in rec {
       };
     } ./pip-install-hook.sh) {};
 
+  propagateWrapperArgsHook = callPackage ({ }:
+    makeSetupHook {
+      name = "propagate-wrapper-args";
+      deps = [ ];
+    } ./propagate-wrapper-args.sh) {};
+
   pytestCheckHook = callPackage ({ pytest }:
     makeSetupHook {
       name = "pytest-check-hook";
diff --git a/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh b/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh
new file mode 100644
index 000000000000..8f2a2662c264
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh
@@ -0,0 +1,33 @@
+# Hook that propagates wrapper arguments up to the
+# python interpreter buildEnv environment.
+echo "Sourcing propagate-wrapper-args.sh"
+
+storeWrapperArgsHook() {
+    # Store the arguments for use by other derivations
+    # and the python interpreter derivation.
+    echo "Executing propagateWrapperArgsHook"
+
+    mkdir -p "$out/nix-support"
+    if [ ${#qtWrapperArgs[@]} -ne 0 ]; then
+        printf '%s\n' "${qtWrapperArgs[@]}" >> "$out/nix-support/make-wrapper-args"
+    fi
+    if [ ${#gappsWrapperArgs[@]} -ne 0 ]; then
+        printf '%s\n' "${gappsWrapperArgs[@]}" >> "$out/nix-support/make-wrapper-args"
+    fi
+    if [ ${#makeWrapperArgs[@]} -ne 0 ]; then
+        printf '%s\n' "${makeWrapperArgs[@]}" >> "$out/nix-support/make-wrapper-args"
+    fi
+}
+
+loadWrapperArgsHook() {
+    # Load the arguments from all the dependencies.
+    # Note: this hook *must* run after storeWrapperArgsHook to
+    # avoid an exponential duplication of the wrapper arguments.
+    for path in $propagatedBuildInputs "$@"; do
+        if [ -f "$path/nix-support/make-wrapper-args" ]; then
+            makeWrapperArgs+=$(cat "$path/nix-support/make-wrapper-args")
+        fi
+    done
+}
+
+postFixupHooks+=(storeWrapperArgsHook loadWrapperArgsHook)
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index df945c645a82..26c1810cb7e8 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -14,6 +14,7 @@
 , flitBuildHook
 , pipBuildHook
 , pipInstallHook
+, propagateWrapperArgsHook
 , pythonCatchConflictsHook
 , pythonImportsCheckHook
 , pythonNamespacesHook
@@ -113,6 +114,7 @@ let
       ensureNewerSourcesForZipFilesHook  # move to wheel installer (pip) or builder (setuptools, flit, ...)?
       pythonRecompileBytecodeHook  # Remove when solved https://github.com/NixOS/nixpkgs/issues/81441
       pythonRemoveTestsDirHook
+      propagateWrapperArgsHook
     ] ++ lib.optionals catchConflicts [
       setuptools pythonCatchConflictsHook
     ] ++ lib.optionals removeBinBytecode [
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index dffad6b98f5e..d3909abb1deb 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -12,7 +12,7 @@
 # Create a python executable that knows about additional packages.
 let
   env = let
-    paths = requiredPythonModules (extraLibs ++ [ python ] ) ;
+    paths = requiredPythonModules (extraLibs ++ [ python ]);
     pythonPath = "${placeholder "out"}/${python.sitePackages}";
     pythonExecutable = "${placeholder "out"}/bin/${python.executable}";
   in buildEnv {
@@ -22,29 +22,40 @@ let
     inherit ignoreCollisions;
     extraOutputsToInstall = [ "out" ] ++ extraOutputsToInstall;
 
-    postBuild = ''
+    buildInputs = [ python.pkgs.propagateWrapperArgsHook ];
+
+    postBuild = with stdenv.lib; ''
       . "${makeWrapper}/nix-support/setup-hook"
 
+      # Load propagated wrapper arguments from each
+      # path in the environment.
+      loadWrapperArgsHook ${concatStringsSep " " paths}
+
       if [ -L "$out/bin" ]; then
           unlink "$out/bin"
       fi
       mkdir -p "$out/bin"
 
-      for path in ${stdenv.lib.concatStringsSep " " paths}; do
+      for path in ${concatStringsSep " " paths}; do
         if [ -d "$path/bin" ]; then
           cd "$path/bin"
           for prg in *; do
             if [ -f "$prg" ]; then
               rm -f "$out/bin/$prg"
               if [ -x "$prg" ]; then
-                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${if permitUserSite then "" else ''--set PYTHONNOUSERSITE "true"''} ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
+                makeWrapper "$path/bin/$prg" "$out/bin/$prg" \
+                  --set NIX_PYTHONPREFIX "$out" \
+                  --set NIX_PYTHONEXECUTABLE ${pythonExecutable} \
+                  --set NIX_PYTHONPATH \
+                    ${pythonPath} \
+                    ${optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} \
+                    ''${makeWrapperArgs[@]}
               fi
             fi
           done
         fi
       done
     '' + postBuild;
-
     inherit (python) meta;
 
     passthru = python.passthru // {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e672fdff124c..c8ab2dac188d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -114,6 +114,7 @@ in {
     flitBuildHook
     pipBuildHook
     pipInstallHook
+    propagateWrapperArgsHook
     pytestCheckHook
     pythonCatchConflictsHook
     pythonImportsCheckHook
