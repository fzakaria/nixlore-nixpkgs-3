From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules: Add a way to forward submodules definitions to the parent.
Date: Mon, 30 Oct 2017 18:21:53 +0000
Message-ID: <30991.patch.7b55101f985a@nixpkgs.nixlore.dev>
In-Reply-To: <30991@nixpkgs.nixlore.dev>
References: <30991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30991/commits/7b55101f985aede4d090b46ea819ed91bcd2a78a
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                               |  3 +-
 lib/modules.nix                               | 35 ++++++++++++++++++-
 lib/tests/modules.sh                          | 13 +++++++
 .../define-forward-loaOfSub-enable.nix        |  8 +++++
 4 files changed, 57 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/define-forward-loaOfSub-enable.nix

diff --git a/lib/default.nix b/lib/default.nix
index 3e30ec515fcb..e012f93332e7 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -104,7 +104,8 @@ let
       mkFixStrictness mkOrder mkBefore mkAfter mkAliasDefinitions
       mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
       mkRenamedOptionModule mkMergedOptionModule mkChangedOptionModule
-      mkAliasOptionModule doRename filterModules;
+      mkAliasOptionModule mkForwardSubmoduleOptionDefinitions doRename
+      filterModules;
     inherit (options) isOption mkEnableOption mkSinkUndeclaredOptions
       mergeDefaultOption mergeOneOption mergeEqualOption getValues
       getFiles optionAttrSetToDocList optionAttrSetToDocList'
diff --git a/lib/modules.nix b/lib/modules.nix
index eb2f89684f3b..389da71ea5bb 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -84,7 +84,10 @@ rec {
             res set._definedNames
         else
           res;
-      result = { inherit options config; };
+      result = {
+        inherit options;
+        config = config // { _options = options; };
+      };
     in result;
 
 
@@ -525,6 +528,36 @@ rec {
       (optional (isOption option && option.isDefined)
         (wrap (mkMerge option.definitions)));
 
+  # Forward the option the option definitions of a submodules, such that the
+  # we do not evaluate a merge function multiple time, in case the merge of
+  # the submodule destroys the input content, and it cannot be re-entered
+  # without losses.
+  #
+  # The first argument is the list of submodules from which the definitions
+  # should be extracted.
+  #
+  # The second argument is a function to retrieve the option from the
+  # configuration of the submodule.
+  #
+  #   services = [ { extraConfig = "42"; } { extraConfig = "51"; } ];
+  #   extraConfig = lib.mkForwardSubmoduleOptionDefinitions
+  #     cfg.services (cfg: extractConfig);
+  #
+  #   namedServices = {
+  #     foo = { extraConfig = "42"; };
+  #     bar = { extraConfig = "51"; };
+  #   };
+  #   extraConfig = lib.mkForwardSubmoduleOptionDefinitions
+  #     (lib.attrValues cfg.services) (cfg: extractConfig);
+  #
+  mkForwardSubmoduleOptionDefinitions = submodules: optionFun:
+    mkMerge (
+      flip concatMap submodules (sm:
+        let option = optionFun sm._options; in
+          (optionals (isOption option && option.isDefined)
+            option.definitions)
+      )
+    );
 
   /* Compatibility. */
   fixMergeModules = modules: args: evalModules { inherit modules args; check = false; };
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index ba0c67fb7d42..a7b9691818e3 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -128,6 +128,19 @@ checkConfigOutput "\"42\"" config.value ./declare-coerced-value.nix
 checkConfigOutput "\"24\"" config.value ./declare-coerced-value.nix ./define-value-string.nix
 checkConfigError 'The option value .* in .* is not a string or integer.' config.value ./declare-coerced-value.nix ./define-value-list.nix
 
+# Check that mkForwardSubmoduleOptionDefinitions is capable of extracting
+# option definitions from the submodules.
+set -- config.enable ./declare-enable.nix ./declare-loaOfSub-any-enable.nix
+checkConfigOutput "false" "$@"
+checkConfigOutput "false" "$@" ./define-forward-loaOfSub-enable.nix
+checkConfigOutput "false" "$@" ./define-loaOfSub-foo.nix
+checkConfigOutput "false" "$@" ./define-loaOfSub-foo.nix ./define-forward-loaOfSub-enable.nix
+checkConfigOutput "false" "$@"  ./define-loaOfSub-foo-enable.nix
+checkConfigOutput "true" "$@"  ./define-loaOfSub-foo-enable.nix ./define-forward-loaOfSub-enable.nix
+checkConfigOutput "true" "$@"  ./define-loaOfSub-foo-enable.nix ./define-loaOfSub-bar-enable.nix ./define-forward-loaOfSub-enable.nix
+
+
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/define-forward-loaOfSub-enable.nix b/lib/tests/modules/define-forward-loaOfSub-enable.nix
new file mode 100644
index 000000000000..c8935778a435
--- /dev/null
+++ b/lib/tests/modules/define-forward-loaOfSub-enable.nix
@@ -0,0 +1,8 @@
+{ lib, config, ... }:
+
+{
+  config = {
+    enable = lib.mkForwardSubmoduleOptionDefinitions
+      (lib.attrValues config.loaOfSub) (cfg: cfg.enable);
+  };
+}
