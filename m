From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.checkedDerivation: init
Date: Sun, 21 Jun 2026 00:00:57 +0000
Message-ID: <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
In-Reply-To: <533770@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770/commits/4d5935f2c3c2c731114299ba82b4390c5656db9a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 94 +++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix       |  1 +
 2 files changed, 95 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c0f41db0ecba..5aa217b75128 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -377,10 +377,104 @@ rec {
     else
       mapAttrs mkAttrOverridable pkgs;
 
+  /**
+    Instantiate a derivation and check a given condition when evaluating. This
+    is not intended to be called by individual derivations, and is instead
+    called by functions like `stdenv.mkDerivation`.
+
+    Unlike `lib.extendDerivation`, this calls `builtins.derivationStrict`
+    directly, which is more performant than extending immediately after calling
+    `builtins.derivation`. For this reason, it's recommended to use this
+    function for new instantiations.
+
+    # Inputs
+
+    `condition`
+
+    : 1\. Function argument
+
+    `passthru`
+
+    : 2\. Function argument
+
+    `drvAttrs`
+
+    : 3\. Function argument
+
+    # Type
+
+    ```
+    checkedDerivation :: Bool -> Any -> AttrSet -> Derivation
+    ```
+  */
+  checkedDerivation =
+    let
+      defaultOutputs = [ "out" ];
+    in
+    condition: passthru:
+    drvAttrs@{
+      outputs ? defaultOutputs,
+      ...
+    }:
+    let
+      strict = derivationStrict drvAttrs;
+      commonAttrs =
+        drvAttrs
+        // (
+          if !drvAttrs ? outputs || outputs == defaultOutputs then
+            {
+              out = mkOutput "out";
+            }
+          else
+            listToAttrs (
+              map (name: {
+                inherit name;
+                value = mkOutput name;
+              }) outputs
+            )
+        )
+        // passthru
+        // {
+          type = "derivation";
+          inherit drvAttrs;
+          outputName = head outputs;
+          all = map mkOutput outputs;
+          drvPath =
+            assert condition;
+            strict.drvPath;
+          outPath =
+            assert condition;
+            strict.${head outputs};
+        };
+
+      mkOutput =
+        outputName:
+        commonAttrs
+        // {
+          inherit outputName;
+          outputSpecified = true;
+          outPath =
+            assert condition;
+            strict.${outputName};
+          # TODO: give the derivation control over the outputs.
+          #       `overrideAttrs` may not be the only attribute that needs
+          #       updating when switching outputs.
+          # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
+          ${if passthru ? overrideAttrs then "overrideAttrs" else null} =
+            f: (passthru.overrideAttrs f).${outputName};
+        };
+    in
+    commonAttrs;
+
   /**
     Add attributes to each output of a derivation without changing
     the derivation itself and check a given condition when evaluating.
 
+    This function should only be used when extending a previously-instantiated
+    derivation. To instantiate a new derivation with a condition, use
+    `lib.checkedDerivation`. In the future, this function may be deprecated in
+    favor of using `meta.problems`.
+
     # Inputs
 
     `condition`
diff --git a/lib/default.nix b/lib/default.nix
index c7bc8d04be75..8a075fe83499 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -417,6 +417,7 @@ let
         makeOverridable
         callPackageWith
         callPackagesWith
+        checkedDerivation
         extendDerivation
         hydraJob
         makeScope
