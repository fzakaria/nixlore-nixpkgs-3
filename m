From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Move secret stuff to lib/secrets.nix and implement [un]protectPath
Date: Mon, 27 Jan 2020 22:38:50 +0000
Message-ID: <78640.patch.c5069def22af@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640/commits/c5069def22af37dc88d736b6f87fa5ea5a13d4c3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  4 ++-
 lib/secrets.nix | 75 +++++++++++++++++++++++++++++++++++++++++++++++++
 lib/types.nix   | 56 +-----------------------------------
 3 files changed, 79 insertions(+), 56 deletions(-)
 create mode 100644 lib/secrets.nix

diff --git a/lib/default.nix b/lib/default.nix
index a29aaa01ad02..a8600053e718 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -32,6 +32,7 @@ let
     modules = callLibs ./modules.nix;
     options = callLibs ./options.nix;
     types = callLibs ./types.nix;
+    secrets = callLibs ./secrets.nix;
 
     # constants
     licenses = callLibs ./licenses.nix;
@@ -120,7 +121,8 @@ let
       scrubOptionValue literalExample showOption showFiles
       unknownModule mkOption;
     inherit (types) isType setType defaultTypeMerge defaultFunctor
-      isOptionType mkOptionType secretInNixStore;
+      isOptionType mkOptionType;
+    inherit (secrets) unprotectPath secretInNixStore;
     inherit (asserts)
       assertMsg assertOneOf;
     inherit (debug) addErrorContextToAttrs traceIf traceVal traceValFn
diff --git a/lib/secrets.nix b/lib/secrets.nix
new file mode 100644
index 000000000000..4dfdd4e88a7c
--- /dev/null
+++ b/lib/secrets.nix
@@ -0,0 +1,75 @@
+{ lib }:
+with lib.strings;
+with lib.types;
+with lib.options;
+rec {
+
+
+  # A type for paths containing secrets
+  secretPath = mkOptionType {
+    name = "secret path";
+    check = x: path.check x && (
+      # Secrets shouldn't be path literals because those could be copied into the store
+      # Secrets also shouldn't be in /nix/store through other means
+      builtins.typeOf x != "path" && ! hasPrefix builtins.storeDir (toString x)
+      # Unless this is explicitly wanted with secretInNixStore
+      || x._secretInNixStore or false);
+    checkFailedMessage = x: optionalString (path.check x) "If you want to import the secret into the globally readable Nix store, use lib.secretInNixStore on the value.";
+    # mergeEqualOption does strictly evaluate all definitions, which can
+    # import paths into /nix/store, but this isn't a problem, since all
+    # definitions will have been checked already, so only paths that *should*
+    # be imported into the store will be evaluated here, namely the ones
+    # marked with secretInNixStore
+    merge = loc: defs: protectPath loc (mergeEqualOption loc defs);
+  };
+
+  /* Explicitly define a secret path in the world-readable Nix store, allowing
+     it to be used as a value for options of type secretPath.
+  */
+  secretInNixStore = path:
+    let
+      storePath =
+        # Type is a literal path, indicating the path to exist in the evaluation
+        # hosts Nix store
+        if builtins.typeOf path == "path" then
+          # Don't import again if the path refers to something in the store
+          if hasPrefix builtins.storeDir (toString path) then
+            builtins.storePath path
+          # Otherwise import the path into the store
+          else builtins.path {
+            name = validDerivationName (baseNameOf path);
+            path = path;
+          }
+        # It's not a literal path, meaning it's something string-like, either
+        # - Without context: It's a store path the evaluation host doesn't know
+        #   about, but the target host will
+        # - With context: It's a store path the evaluation host will build and
+        #   transfer to the target host
+        else if hasPrefix builtins.storeDir (toString path) then
+          # Both above cases can be handled by just passing along the path
+          # directly
+          path
+        # The path is neither a /nix/store path nor is it a literal path,
+        # meaning there's no way to put this path into the store
+        else throw ("secretInNixStore: The path '${toString path}' can't be in "
+          + "the Nix store. You probably don't need to use secretInNixStore for "
+          + "this path.");
+    # Evaluate the path right away to trigger the error early
+    in builtins.seq storePath {
+      # Set outPath such interpolating this string yields the store path
+      outPath = storePath;
+      _secretInNixStore = true;
+    };
+
+
+  protectPath = loc: path: {
+    __toString = throw "The value of `${lib.concatStringsSep "." loc}' is a protected path to a secret, which needs to be explicitly unprotected with `lib.unprotectPath' in order to be usable.";
+    # Argument such that it doesn't get called by any automatic means
+    wrappedPath = { _nixos_protected_path }: path;
+  };
+
+  unprotectPath = protectedPath: protectedPath.wrappedPath {
+    _nixos_protected_path = null;
+  };
+
+}
diff --git a/lib/types.nix b/lib/types.nix
index 22dfcd9fee64..6e93b74dd9d7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -255,23 +255,7 @@ rec {
       merge = mergeEqualOption;
     };
 
-    # A type for paths containing secrets
-    secretPath = mkOptionType {
-      name = "secret path";
-      check = x: path.check x && (
-        # Secrets shouldn't be path literals because those could be copied into the store
-        # Secrets also shouldn't be in /nix/store through other means
-        builtins.typeOf x != "path" && ! hasPrefix builtins.storeDir (toString x)
-        # Unless this is explicitly wanted with secretInNixStore
-        || x._secretInNixStore or false);
-      checkFailedMessage = x: optionalString (path.check x) "If you want to import the secret into the globally readable Nix store, use lib.secretInNixStore on the value.";
-      # mergeEqualOption does strictly evaluate all definitions, which can
-      # import paths into /nix/store, but this isn't a problem, since all
-      # definitions will have been checked already, so only paths that *should*
-      # be imported into the store will be evaluated here, namely the ones
-      # marked with secretInNixStore
-      merge = mergeEqualOption;
-    };
+    inherit (lib.secrets) secretPath;
 
     # drop this in the future:
     list = builtins.trace "`types.list` is deprecated; use `types.listOf` instead" types.listOf;
@@ -647,44 +631,6 @@ rec {
 
   };
 
-  /* Explicitly define a secret path in the world-readable Nix store, allowing
-     it to be used as a value for options of type secretPath.
-  */
-  secretInNixStore = path:
-    let
-      storePath =
-        # Type is a literal path, indicating the path to exist in the evaluation
-        # hosts Nix store
-        if builtins.typeOf path == "path" then
-          # Don't import again if the path refers to something in the store
-          if hasPrefix builtins.storeDir (toString path) then
-            builtins.storePath path
-          # Otherwise import the path into the store
-          else builtins.path {
-            name = validDerivationName (baseNameOf path);
-            path = path;
-          }
-        # It's not a literal path, meaning it's something string-like, either
-        # - Without context: It's a store path the evaluation host doesn't know
-        #   about, but the target host will
-        # - With context: It's a store path the evaluation host will build and
-        #   transfer to the target host
-        else if hasPrefix builtins.storeDir (toString path) then
-          # Both above cases can be handled by just passing along the path
-          # directly
-          path
-        # The path is neither a /nix/store path nor is it a literal path,
-        # meaning there's no way to put this path into the store
-        else throw ("secretInNixStore: The path '${toString path}' can't be in "
-          + "the Nix store. You probably don't need to use secretInNixStore for "
-          + "this path.");
-    # Evaluate the path right away to trigger the error early
-    in builtins.seq storePath {
-      # Set outPath such interpolating this string yields the store path
-      outPath = storePath;
-      _secretInNixStore = true;
-    };
-
 };
 
 in outer_types // outer_types.types
