From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix #7272 - Add importsArgs list, to filter out arguments which are eagerly provided by the module system.
Date: Wed, 13 May 2015 20:54:20 +0000
Message-ID: <7835.patch.de775531d64e@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835/commits/de775531d64ed395fd5f22f33154621101e6ca29
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               | 36 ++++++++++++++-----
 lib/tests/modules.sh                          |  4 +++
 .../modules/default-imports-define-enable.nix |  7 ++++
 3 files changed, 39 insertions(+), 8 deletions(-)
 create mode 100644 lib/tests/modules/default-imports-define-enable.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index f394410969a2..5a768ca099b2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -51,7 +51,7 @@ rec {
         };
       };
 
-      closed = closeModules (modules ++ [ internalModule ]) { inherit config options; lib = import ./.; };
+      closed = closeModules (modules ++ [ internalModule ]) (args // { inherit config options; lib = import ./.; });
 
       # Note: the list of modules is reversed to maintain backward
       # compatibility with the old module system.  Not sure if this is
@@ -102,7 +102,7 @@ rec {
      of ‘options’, ‘config’ and ‘imports’ attributes. */
   unifyModuleSyntax = file: key: m:
     if m ? config || m ? options then
-      let badAttrs = removeAttrs m ["imports" "options" "config" "key" "_file"]; in
+      let badAttrs = removeAttrs m ["imports" "importsArgs" "options" "config" "key" "_file"]; in
       if badAttrs != {} then
         throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by assignments to the top-level attributes `config' or `options'."
       else
@@ -120,7 +120,7 @@ rec {
         config = removeAttrs m ["key" "_file" "require" "imports"];
       };
 
-  applyIfFunction = key: f: args@{config, options, lib}: if isFunction f then
+  applyIfFunction = key: f: args@{config, ...}: if isFunction f then
     let
       # Module arguments are resolved in a strict manner when attribute set
       # deconstruction is used.  As the arguments are now defined with the
@@ -136,12 +136,32 @@ rec {
       # evaluation of the option.
       requiredArgs = builtins.attrNames (builtins.functionArgs f);
       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
-      extraArgs = builtins.listToAttrs (map (name: {
-        inherit name;
-        value = addErrorContext (context name) config._module.args.${name};
-      }) requiredArgs);
 
-    in f (extraArgs // args)
+      stage = except: rec {
+        configArgs = subtractLists except requiredArgs;
+        extraArgs = builtins.listToAttrs (map (name: {
+          inherit name;
+          value = addErrorContext (context name) config._module.args.${name};
+        }) configArgs);
+
+        result = f (extraArgs // args);
+      };
+
+      # In order to work-around reflexivity issues, such as default values,
+      # we have to ask the module if some of its arguments are necessary for
+      # importing another module.
+      #
+      # To solve this issue, we evaluate a module a first time to look for
+      # the importsArgs within the module, then we re-evaluate the same
+      # function but with the correct set of arguments.
+      stage1 = (stage []).result;
+      stage2 =
+        if stage1 ? importsArgs then
+          (stage stage1.importsArgs).result
+        else
+          stage1;
+
+    in stage2
   else
     f;
 
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 66c6f560fbe8..f177d3084e8e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -107,6 +107,10 @@ set -- config.enable ./declare-enable.nix ./define-enable.nix ./define-loaOfSub-
 checkConfigError 'The option .* defined in .* does not exist.' "$@"
 checkConfigOutput "true" "$@" ./define-module-check.nix
 
+# Check importsArgs with a default value.
+set -- config.enable ./declare-enable.nix
+checkConfigOutput "true" "$@" ./default-imports-define-enable.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/default-imports-define-enable.nix b/lib/tests/modules/default-imports-define-enable.nix
new file mode 100644
index 000000000000..ddeca86530ee
--- /dev/null
+++ b/lib/tests/modules/default-imports-define-enable.nix
@@ -0,0 +1,7 @@
+{ otherModule ? ./define-enable.nix, ... }:
+
+{
+  imports = [ otherModule ];
+  importsArgs = [ "otherModule" ];
+  config = {};
+}
