From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Add test cases to ensure that the onefix, and abifix are keeping the same hashes if there is no fixes.
Date: Fri, 06 Nov 2015 22:10:53 +0000
Message-ID: <10851.patch.ca70916a9fa2@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/ca70916a9fa2ec8a3a47c3ef93904cb36d1179ed
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/security/abifix-noop.nix      |  9 +++
 pkgs/test/security/lib.nix              | 82 +++++++++++++++++++++++++
 pkgs/test/security/onefix-noop.nix      |  6 ++
 pkgs/test/security/static-analaysis.nix | 46 +-------------
 4 files changed, 99 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/test/security/abifix-noop.nix
 create mode 100644 pkgs/test/security/lib.nix
 create mode 100644 pkgs/test/security/onefix-noop.nix

diff --git a/pkgs/test/security/abifix-noop.nix b/pkgs/test/security/abifix-noop.nix
new file mode 100644
index 000000000000..c8fef3331f7c
--- /dev/null
+++ b/pkgs/test/security/abifix-noop.nix
@@ -0,0 +1,9 @@
+# Check that evaluating all the packages, with the abi patching mechanism
+# with no fixes is effectively a no-op.
+
+with import ./lib.nix;
+
+assert builtins.trace "Found ${builtins.toString (builtins.length pkgsDrvs)} packages." true;
+assert builtins.length pkgsDrvs == builtins.length abifixDrvs;
+assert lib.all lib.id (zipPkgs pkgsDrvs abifixDrvs);
+true
diff --git a/pkgs/test/security/lib.nix b/pkgs/test/security/lib.nix
new file mode 100644
index 000000000000..fe105ed6c225
--- /dev/null
+++ b/pkgs/test/security/lib.nix
@@ -0,0 +1,82 @@
+let
+  lib = import ../../../lib;
+in
+
+with lib;
+
+rec {
+  inherit lib;
+
+  originalPackages = {
+    adapters = import ../../../pkgs/stdenv/adapters.nix;
+    builders = import ../../../pkgs/build-support/trivial-builders.nix;
+    stdenv = import ../../../pkgs/top-level/stdenv.nix;
+    all = import ../../../pkgs/top-level/all-packages.nix;
+    aliases = import ../../../pkgs/top-level/aliases.nix;
+  };
+
+  pkgs = import ../../../. {
+    defaultPackages = originalPackages;
+    quickfixPackages = null;
+    doPatchWithDependencies = false;
+  } // { recurseForDerivations = true; };
+
+  onefix = import ../../../. {
+    defaultPackages = originalPackages;
+    quickfixPackages = originalPackages;
+    doPatchWithDependencies = false;
+  } // { recurseForDerivations = true; };
+
+  abifix = import ../../../. {
+    defaultPackages = originalPackages;
+    quickfixPackages = originalPackages;
+    doPatchWithDependencies = true;
+  } // { recurseForDerivations = true; };
+
+  # This is the same as the `collectWithPath` function of Nixpkgs's library,
+  # except that it uses `tryEval` to ignore invalid evaluations, such as
+  # broken and unfree packages.
+  #
+  # Example:
+  #   maybeCollectWithPath (x: x ? outPath)
+  #      { a = { outPath = "a/"; }; b = { outPath = "b/"; }; }
+  #   => [ { path = ["a"]; value = { outPath = "a/"; }; }
+  #        { path = ["b"]; value = { outPath = "b/"; }; }
+  #      ]
+  #
+  maybeCollectWithPath = pred: attrs: with lib;
+    let
+      collectInternal = path: attrs:
+        # assert __trace (["maybeCollectWithPath::"] ++ path) true;
+        addErrorContext "while collecting derivations under ${concatStringsSep "." path}:" (
+        if pred attrs then
+          [ { path = concatStringsSep "." path; value = attrs; } ]
+        else if isAttrs attrs && attrs.recurseForDerivations or false then
+          concatMap (name: maybeCollectInternal (path ++ [name]) attrs.${name})
+            (attrNames attrs)
+        else
+          []);
+
+       maybeCollectInternal = path: attrs:
+         # Some evaluation of isAttrs might raise an assertion while
+         # evaluating Nixpkgs, tryEval is used to work-around this issue.
+         let res = builtins.tryEval (collectInternal path attrs); in
+         if res.success then res.value
+         else [];
+
+    in
+      maybeCollectInternal [] attrs;
+
+  # Collect all derivations.
+  collectDerivations = with lib; pkgs:
+    maybeCollectWithPath (drv: isDerivation drv && drv.outPath != "") pkgs;
+
+  pkgsDrvs = collectDerivations pkgs;
+  onefixDrvs = collectDerivations onefix;
+  abifixDrvs = collectDerivations abifix;
+
+  # Zip all packages collected so far, and verify that they are equal.
+  zipPkgs =
+    lib.zipListsWith
+      (p: o: p.path == o.path && p.value.outPath == o.value.outPath);
+}
diff --git a/pkgs/test/security/onefix-noop.nix b/pkgs/test/security/onefix-noop.nix
new file mode 100644
index 000000000000..a8c40d540f82
--- /dev/null
+++ b/pkgs/test/security/onefix-noop.nix
@@ -0,0 +1,6 @@
+with import ./lib.nix;
+
+assert builtins.trace "Found ${builtins.toString (builtins.length pkgsDrvs)} packages." true;
+assert builtins.length pkgsDrvs == builtins.length onefixDrvs;
+assert lib.all lib.id (zipPkgs pkgsDrvs onefixDrvs);
+true
diff --git a/pkgs/test/security/static-analaysis.nix b/pkgs/test/security/static-analaysis.nix
index 4462c6e91cd4..14a7d3958466 100644
--- a/pkgs/test/security/static-analaysis.nix
+++ b/pkgs/test/security/static-analaysis.nix
@@ -10,16 +10,12 @@
 # This file is made to analyze and report issues in the resolutions of
 # dependencies such that we can generate safe security updates.
 
+with import ./lib.nix;
+
 let
   # Load Nixpkgs without any additional wrapping.
-  pkgs = import ../../../. {
-    quickfixPackages = null;
-    doPatchWithDependencies = false;
-  };
   pkgsFun = pkgs.__unfix__;
 
-  lib = pkgs.lib;
-
   # These attributes are unrolling the fix-point of Nixpkgs over a few
   # numbers of iteration, and all derivations of each iteration are annotated
   # with their generation number.
@@ -108,44 +104,6 @@ let
     recurseForDerivations = true;
   };
 
-  # This is the same as the `collectWithPath` function of Nixpkgs's library,
-  # except that it uses `tryEval` to ignore invalid evaluations, such as
-  # broken and unfree packages.
-  #
-  # Example:
-  #   maybeCollectWithPath (x: x ? outPath)
-  #      { a = { outPath = "a/"; }; b = { outPath = "b/"; }; }
-  #   => [ { path = ["a"]; value = { outPath = "a/"; }; }
-  #        { path = ["b"]; value = { outPath = "b/"; }; }
-  #      ]
-  #
-  maybeCollectWithPath = pred: attrs: with lib;
-    let
-      collectInternal = path: attrs:
-        # assert __trace (["maybeCollectWithPath::"] ++ path) true;
-        addErrorContext "while collecting derivations under ${concatStringsSep "." path}:" (
-        if pred attrs then
-          [ { path = concatStringsSep "." path; value = attrs; } ]
-        else if isAttrs attrs && attrs.recurseForDerivations or false then
-          concatMap (name: maybeCollectInternal (path ++ [name]) attrs.${name})
-            (attrNames attrs)
-        else
-          []);
-
-       maybeCollectInternal = path: attrs:
-         # Some evaluation of isAttrs might raise an assertion while
-         # evaluating Nixpkgs, tryEval is used to work-around this issue.
-         let res = builtins.tryEval (collectInternal path attrs); in
-         if res.success then res.value
-         else [];
-
-    in
-      maybeCollectInternal [] attrs;
-
-  # Collect all derivations.
-  collectDerivations = with lib; pkgs:
-    maybeCollectWithPath (drv: isDerivation drv && drv.outPath != "") pkgs;
-
   # Look at the collected derivations, and annotate each derivation with
   # some errors/warnings that should be considered. Filter out any
   # derivation which does not represent a risk for applying security
