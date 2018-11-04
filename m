From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add private options to the module system
Date: Sun, 04 Nov 2018 22:32:42 +0000
Message-ID: <49766.patch.bd4f2cd10d46@nixpkgs.nixlore.dev>
In-Reply-To: <49766@nixpkgs.nixlore.dev>
References: <49766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49766/commits/bd4f2cd10d46c3b9a546d3d631e3962266ec4df7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                                 |  9 ++++++++-
 lib/options.nix                                 |  6 ++++++
 lib/tests/modules.sh                            | 12 ++++++++++++
 lib/tests/modules/declare-writeOnly-options.nix | 13 +++++++++++++
 lib/tests/modules/define-writeOnly-options.nix  |  4 ++++
 5 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/declare-writeOnly-options.nix
 create mode 100644 lib/tests/modules/define-writeOnly-options.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 5fb83a4a538c..f1a6bf511579 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -324,7 +324,7 @@ rec {
       # Check whether the option is defined, and apply the ‘apply’
       # function to the merged value.  This allows options to yield a
       # value computed from the definitions.
-      value =
+      internalValue =
         if !res.isDefined then
           throw "The option `${showOption loc}' is used but not defined."
         else if opt ? apply then
@@ -332,8 +332,15 @@ rec {
         else
           res.mergedValue;
 
+      writeOnlyError =
+        throw "The option `${showOption loc}' is writeOnly. ${opt.writeOnlyErrorMessage or "Its value should only be used in the defining module."}";
+
+      value = if opt.writeOnly or false then writeOnlyError else internalValue;
+
     in opt //
       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
+        # Only use this in the defining module.
+        inherit internalValue;
         inherit (res.defsFinal') highestPrio;
         definitions = map (def: def.value) res.defsFinal;
         files = map (def: def.file) res.defsFinal;
diff --git a/lib/options.nix b/lib/options.nix
index 791930eafbd0..3fcfe3cc0f30 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -48,6 +48,12 @@ rec {
     visible ? null,
     # Whether the option can be set only once
     readOnly ? null,
+    # Whether the option value should be used in the defining module only,
+    # where it is available as options.<...>.writeOnly.
+    # This is not enforced.
+    writeOnly ? null,
+    # Optional error message to show when writeOnly option is accessed
+    writeOnlyErrorMessage ? null,
     # Obsolete, used by types.optionSet.
     options ? null
     } @ attrs:
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b83e1eb7d82d..578124de97e7 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -149,6 +149,18 @@ checkConfigOutput "1 2 3 4 5 6 7 8 9 10" config.result ./loaOf-with-long-list.ni
 # Check loaOf with many merges of lists.
 checkConfigOutput "1 2 3 4 5 6 7 8 9 10" config.result ./loaOf-with-many-list-merges.nix
 
+# Check writeOnly options
+
+#  * default error
+checkConfigError "The option \`shy' is writeOnly. Its value should only be used in the defining module." config.shy ./declare-writeOnly-options.nix ./define-writeOnly-options.nix
+
+#  * custom error
+checkConfigError "The option \`notRecommended' is writeOnly. Read from the recommended option instead." config.notRecommended ./declare-writeOnly-options.nix ./define-writeOnly-options.nix
+
+#  * use internalValue
+checkConfigOutput "<silence>" options.shy.internalValue ./declare-writeOnly-options.nix ./define-writeOnly-options.nix
+
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/declare-writeOnly-options.nix b/lib/tests/modules/declare-writeOnly-options.nix
new file mode 100644
index 000000000000..ab6594111e86
--- /dev/null
+++ b/lib/tests/modules/declare-writeOnly-options.nix
@@ -0,0 +1,13 @@
+{ lib, ... }:
+{
+  options.shy = lib.mkOption {
+    writeOnly = true;
+    type = lib.types.string;
+  };
+
+  options.notRecommended = lib.mkOption {
+    writeOnly = true;
+    writeOnlyErrorMessage = "Read from the recommended option instead.";
+    type = lib.types.string;
+  };
+}
diff --git a/lib/tests/modules/define-writeOnly-options.nix b/lib/tests/modules/define-writeOnly-options.nix
new file mode 100644
index 000000000000..2dfe47ba52d6
--- /dev/null
+++ b/lib/tests/modules/define-writeOnly-options.nix
@@ -0,0 +1,4 @@
+{
+  shy = "<silence>";
+  notRecommended = "Kind of weird value. Use something else.";
+}
