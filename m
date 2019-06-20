From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Thu, 20 Jun 2019 05:28:40 +0000
Message-ID: <63553.patch.8eef91260fec@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553/commits/8eef91260fecdb6685b525d2d9aab121e9938457
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using only `mkForce`/`mkOverride`, a module or configuration has no way
of removing an attribute specified elsewhere; the best you could do is
to replace that attribute with a null, empty set, or similar. This may
result in undesired behavior, if a module implementation takes some
action for every attribute in a set, for example.

`mkOverrideUnset` is a function intended to be used like `mkOverride`: a
`config.some.attribute.path = lib.mkOverrideUnset p` means that, if `p`
is the winning priority among all definitions of `some.attribute.path`,
then `some.attribute.path` will not exist at all in the final
configuration values.

`mkUnset` is a shorthand for `mkOverrideUnset 50`, analogous to
`mkForce`.
---
 lib/default.nix                               |  8 +++---
 lib/modules.nix                               | 27 ++++++++++++++++---
 lib/tests/modules.sh                          | 16 ++++++++++-
 lib/tests/modules/declare-attrs.nix           | 23 ++++++++++++++++
 .../modules/define-attrs-bravo-force.nix      |  5 ++++
 .../modules/define-attrs-bravo-override.nix   |  5 ++++
 .../define-attrs-bravo-overrideUnset.nix      |  5 ++++
 lib/tests/modules/unset-attrs-bravo.nix       |  5 ++++
 nixos/doc/manual/development/option-def.xml   |  9 +++++++
 nixos/doc/manual/release-notes/rl-1909.xml    |  5 ++++
 10 files changed, 100 insertions(+), 8 deletions(-)
 create mode 100644 lib/tests/modules/declare-attrs.nix
 create mode 100644 lib/tests/modules/define-attrs-bravo-force.nix
 create mode 100644 lib/tests/modules/define-attrs-bravo-override.nix
 create mode 100644 lib/tests/modules/define-attrs-bravo-overrideUnset.nix
 create mode 100644 lib/tests/modules/unset-attrs-bravo.nix

diff --git a/lib/default.nix b/lib/default.nix
index 3efaaf0f8f9e..26a5cb2d91b0 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -106,10 +106,10 @@ let
       pushDownProperties dischargeProperties filterOverrides
       sortProperties fixupOptionType mkIf mkAssert mkMerge mkOverride
       mkOptionDefault mkDefault mkForce mkVMOverride mkStrict
-      mkFixStrictness mkOrder mkBefore mkAfter mkAliasDefinitions
-      mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
-      mkRenamedOptionModule mkMergedOptionModule mkChangedOptionModule
-      mkAliasOptionModule doRename filterModules;
+      mkFixStrictness mkOverrideUnset mkUnset mkOrder mkBefore mkAfter
+      mkAliasDefinitions mkAliasAndWrapDefinitions fixMergeModules
+      mkRemovedOptionModule mkRenamedOptionModule mkMergedOptionModule
+      mkChangedOptionModule mkAliasOptionModule doRename filterModules;
     inherit (options) isOption mkEnableOption mkSinkUndeclaredOptions
       mergeDefaultOption mergeOneOption mergeEqualOption getValues
       getFiles optionAttrSetToDocList optionAttrSetToDocList'
diff --git a/lib/modules.nix b/lib/modules.nix
index 0869eae1982b..de0be38b681f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -352,7 +352,16 @@ rec {
         ) defs;
 
         # Process mkOverride properties.
-        defs'' = filterOverrides' defs';
+        defs'' =
+          let
+            winners = filterOverrides' defs';
+            setDefs = filter (def: def ? value) winners.values;
+            unsetDefs = filter (def: !(def ? value)) winners.values;
+          in
+            if length setDefs > 0 && length unsetDefs > 0 then
+              throw "The option `${showOption loc}' is defined in:\n - ${concatStringsSep "\n - " (getFiles setDefs)}\nand unset in:\n - ${concatStringsSep "\n - " (getFiles unsetDefs)}."
+            else
+              winners // { values = setDefs; };
 
         # Sort mkOrder properties.
         defs''' =
@@ -399,7 +408,7 @@ rec {
       concatMap pushDownProperties cfg.contents
     else if cfg._type or "" == "if" then
       map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
-    else if cfg._type or "" == "override" then
+    else if cfg._type or "" == "override" && cfg ? content then
       map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
     else # FIXME: handle mkOrder?
       [ cfg ];
@@ -453,7 +462,12 @@ rec {
     let
       getPrio = def: if def.value._type or "" == "override" then def.value.priority else defaultPriority;
       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
-      strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
+      strip = def:
+        if def.value._type or "" == "override" then
+          if def.value ? content
+          then def // { value = def.value.content; }
+          else removeAttrs def ["value"]
+        else def;
     in {
       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
       inherit highestPrio;
@@ -526,6 +540,13 @@ rec {
 
   mkFixStrictness = id; # obsolete, no-op
 
+  mkOverrideUnset = priority:
+    { _type = "override";
+      inherit priority;
+    };
+
+  mkUnset = mkOverrideUnset 50;
+
   mkOrder = priority: content:
     { _type = "order";
       inherit priority content;
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index eadaa0521b35..735641a1c450 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -46,7 +46,7 @@ checkConfigError() {
         reportFailure "$@"
         return 1
     else
-        if echo "$err" | grep --silent "$errorContains" ; then
+        if echo "$err" | grep -z --silent "$errorContains" ; then
             pass=$((pass + 1))
             return 0;
         else
@@ -155,6 +155,20 @@ checkConfigOutput "true" config.enableAlias ./alias-with-priority.nix
 checkConfigOutput "false" config.enable ./alias-with-priority-can-override.nix
 checkConfigOutput "false" config.enableAlias ./alias-with-priority-can-override.nix
 
+# Check mkUnset.
+checkConfigOutput "alpha bravo charlie" config.names ./declare-attrs.nix
+checkConfigOutput "alpha charlie" config.names ./declare-attrs.nix ./unset-attrs-bravo.nix
+checkConfigError "attribute 'bravo' in selection path 'config.attrs.bravo' not found" config.attrs.bravo ./declare-attrs.nix ./unset-attrs-bravo.nix
+
+# Check that mkUnset/mkOverrideUnset compete with mkForce/mkOverride.
+set -- ./declare-attrs.nix ./unset-attrs-bravo.nix ./define-attrs-bravo-override.nix
+checkConfigOutput "alpha bravo charlie" config.names "$@"
+checkConfigOutput "1 29 3" config.values "$@"
+checkConfigError $'The option .* is defined in:\n - .*/define-attrs-bravo-force\\.nix\nand unset in: - .*/unset-attrs-bravo\\.nix\\.' config.names ./declare-attrs.nix ./unset-attrs-bravo.nix ./define-attrs-bravo-force.nix
+set -- ./declare-attrs.nix ./define-attrs-bravo-overrideUnset.nix ./define-attrs-bravo-force.nix
+checkConfigOutput "alpha charlie" config.names "$@"
+checkConfigOutput "1 3" config.values "$@"
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/declare-attrs.nix b/lib/tests/modules/declare-attrs.nix
new file mode 100644
index 000000000000..44c8b4c04d3d
--- /dev/null
+++ b/lib/tests/modules/declare-attrs.nix
@@ -0,0 +1,23 @@
+{ config, lib, ... }:
+
+{
+  options = {
+    attrs = lib.mkOption {
+      type = lib.types.attrsOf lib.types.int;
+    };
+
+    names = lib.mkOption {
+      type = lib.types.str;
+    };
+
+    values = lib.mkOption {
+      type = lib.types.str;
+    };
+  };
+
+  config = {
+    attrs = { alpha = 1; bravo = 2; charlie = 3; };
+    names = toString (lib.attrNames config.attrs);
+    values = toString (lib.attrValues config.attrs);
+  };
+}
diff --git a/lib/tests/modules/define-attrs-bravo-force.nix b/lib/tests/modules/define-attrs-bravo-force.nix
new file mode 100644
index 000000000000..158cdee2fbc5
--- /dev/null
+++ b/lib/tests/modules/define-attrs-bravo-force.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+
+{
+  attrs.bravo = lib.mkForce 29;
+}
diff --git a/lib/tests/modules/define-attrs-bravo-override.nix b/lib/tests/modules/define-attrs-bravo-override.nix
new file mode 100644
index 000000000000..50b6bb1714e5
--- /dev/null
+++ b/lib/tests/modules/define-attrs-bravo-override.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+
+{
+  attrs.bravo = lib.mkOverride 10 29;
+}
diff --git a/lib/tests/modules/define-attrs-bravo-overrideUnset.nix b/lib/tests/modules/define-attrs-bravo-overrideUnset.nix
new file mode 100644
index 000000000000..17b5df3bf796
--- /dev/null
+++ b/lib/tests/modules/define-attrs-bravo-overrideUnset.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+
+{
+  attrs.bravo = lib.mkOverrideUnset 10;
+}
diff --git a/lib/tests/modules/unset-attrs-bravo.nix b/lib/tests/modules/unset-attrs-bravo.nix
new file mode 100644
index 000000000000..40b79ba985d8
--- /dev/null
+++ b/lib/tests/modules/unset-attrs-bravo.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+
+{
+  attrs.bravo = lib.mkUnset;
+}
diff --git a/nixos/doc/manual/development/option-def.xml b/nixos/doc/manual/development/option-def.xml
index 50a705d0cb8e..4202ee5feb1a 100644
--- a/nixos/doc/manual/development/option-def.xml
+++ b/nixos/doc/manual/development/option-def.xml
@@ -74,6 +74,15 @@ services.openssh.enable = mkOverride 10 false;
    discarded. The function <varname>mkForce</varname> is equal to
    <varname>mkOverride 50</varname>.
   </para>
+  <para>
+   The function <varname>mkOverrideUnset</varname> can be used instead to
+   remove an attribute that was defined in another module. It also takes a
+   priority, but no replacement value. For convenience,
+   <varname>mkUnset</varname> is equal to <varname>mkOverrideUnset 50</varname>.
+   Note that attempting to unset an attribute with the same priority as a
+   definition for that attribute is an error (unless they are both overridden by
+   a definition with a lower priority).
+  </para>
  </simplesect>
 
  <simplesect xml:id="sec-option-definitions-merging">
diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 0e067cf1f55b..07abfec2a59f 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -375,6 +375,11 @@
      installer after creating <literal>/var/lib/nextcloud</literal>.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The <varname>mkOverrideUnset</varname> function and <varname>mkUnset</varname> constant have been added to <varname>lib</varname>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
