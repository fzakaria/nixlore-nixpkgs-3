From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: delay/remove 4 deprecation warnings
Date: Tue, 29 Oct 2019 16:34:04 +0000
Message-ID: <72260.patch.8174cc9b0921@nixpkgs.nixlore.dev>
In-Reply-To: <72260@nixpkgs.nixlore.dev>
References: <72260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72260/commits/8174cc9b09216c680f4c5d5dab0755c305349c10
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was seen when, for example, I've tried to nix-shell into docs:

```
$ nix-shell nixpkgs/doc
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead

nix-shell $
```

IMO it is clutter, so I did a few adjustments:

1. For multi-arity functions I've moved deprecation warning deeper, so
    shallow function evaluation doesn't trigger warning message, only deep evaluation does that.
2. Move function to `lib/deprecated.nix`.
   a) for 0-arity functions (lib.nixpkgsVersion) I've also removed deprecation
      message, as there is no way to silence it other way.

The worst thing is deprecation message removed for `lib.nixpkgsVersion`, but
I hope future linters will be able to scan `lib/deprecated.nix` and report deprecated
stuff before evaluation.
---
 lib/attrsets.nix   | 6 ------
 lib/debug.nix      | 4 ++--
 lib/default.nix    | 6 +++---
 lib/deprecated.nix | 8 ++++++++
 lib/modules.nix    | 2 +-
 lib/trivial.nix    | 2 --
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 086c3d746fc1..38318146903b 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -473,10 +473,4 @@ rec {
   /* Pick the outputs of packages to place in buildInputs */
   chooseDevOutputs = drvs: builtins.map getDev drvs;
 
-  /*** deprecated stuff ***/
-
-  zipWithNames = zipAttrsWithNames;
-  zip = builtins.trace
-    "lib.zip is deprecated, use lib.zipAttrsWith instead" zipAttrsWith;
-
 }
diff --git a/lib/debug.nix b/lib/debug.nix
index 2879f72ed2ba..fa9dbb35aa69 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -178,7 +178,7 @@ rec {
           + "for your uses (`lib.concat(Map)StringsSep`)." )
     (lib.concatStringsSep "; " (map (x: "${x}=") (attrNames a)));
 
-  showVal = with lib;
+  showVal = xx: with lib;
     trace ( "Warning: `showVal` is deprecated "
           + "and will be removed in the next release, "
           + "please use `traceSeqN`" )
@@ -196,7 +196,7 @@ rec {
       go = x: generators.toPretty
         { allowPrettyValues = true; }
         (modify x);
-    in go);
+    in go) xx;
 
   traceXMLVal = x:
     trace ( "Warning: `traceXMLVal` is deprecated "
diff --git a/lib/default.nix b/lib/default.nix
index 74d508ec1d6e..add64a5dcf36 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -59,7 +59,7 @@ let
       stringLength sub substring tail;
     inherit (trivial) id const pipe concat or and bitAnd bitOr bitXor
       bitNot boolToString mergeAttrs flip mapNullable inNixShell min max
-      importJSON warn info showWarnings nixpkgsVersion version mod compare
+      importJSON warn info showWarnings version mod compare
       splitByAndCompare functionArgs setFunctionArgs isFunction;
     inherit (fixedPoints) fix fix' converge extends composeExtensions
       makeExtensible makeExtensibleWithCustomName;
@@ -70,7 +70,7 @@ let
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
-      getLib getDev chooseDevOutputs zipWithNames zip;
+      getLib getDev chooseDevOutputs;
     inherit (lists) singleton forEach foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
@@ -133,7 +133,7 @@ let
       mergeAttrsNoOverride mergeAttrByFunc mergeAttrsByFuncDefaults
       mergeAttrsByFuncDefaultsClean mergeAttrBy
       fakeSha256 fakeSha512
-      nixType imap;
+      nixType imap nixpkgsVersion zipWithNames zip;
     inherit (versions)
       splitVersion;
   });
diff --git a/lib/deprecated.nix b/lib/deprecated.nix
index 155d6f0c3611..7f9a16639125 100644
--- a/lib/deprecated.nix
+++ b/lib/deprecated.nix
@@ -274,4 +274,12 @@ rec {
   # Fake hashes. Can be used as hash placeholders, when computing hash ahead isn't trivial
   fakeSha256 = "0000000000000000000000000000000000000000000000000000000000000000";
   fakeSha512 = "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
+
+  # deprecated in favor for 'lib.version'. See 9274ea390348e17f766732e7fbd335e3bc164954
+  nixpkgsVersion = lib.trivial.version;
+
+  zipWithNames = zipAttrsWithNames;
+  zip = x: builtins.trace
+    "'lib.zip' is deprecated, use 'lib.zipAttrsWith' instead" zipAttrsWith x;
+
 }
diff --git a/lib/modules.nix b/lib/modules.nix
index 71672c7d112b..b76a74c1cc18 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -520,7 +520,7 @@ rec {
   mkForce = mkOverride 50;
   mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
 
-  mkStrict = builtins.trace "`mkStrict' is obsolete; use `mkOverride 0' instead." (mkOverride 0);
+  mkStrict = x: mkOverride 0 (builtins.trace "'mkStrict' is obsolete; use 'mkOverride 0' instead." x);
 
   mkFixStrictness = id; # obsolete, no-op
 
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 3a25e31fb052..490115faef62 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -196,8 +196,6 @@ rec {
        else if lib.pathExists revisionFile then lib.fileContents revisionFile
        else default;
 
-  nixpkgsVersion = builtins.trace "`lib.nixpkgsVersion` is deprecated, use `lib.version` instead!" version;
-
   /* Determine whether the function is being called from inside a Nix
      shell.
 
