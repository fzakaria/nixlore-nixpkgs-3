From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: add the selectorFunction type
Date: Tue, 07 Aug 2018 10:09:56 +0000
Message-ID: <44601.patch.5d3ce1e81030@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601/commits/5d3ce1e81030c369dff7d33c8de53a771f963f42
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used to type options like:

  services.xserver.windowManager.xmonad.extraPackages

that specify functions that take an attribute set containing packages
/ plugins and return a list containing a selection of the values in
this set.

The reason we need a dedicated type for this is to define the correct
merge behaviour. Without the selectorFunction type merging multiple
selector function option definitions results in an evaluation error.
The selectorFunction merges definitions by returning a new selector
function that applies the selector functions of all the definitions to
the given input and concatenates the results.
---
 lib/tests/modules.sh                          |  3 ++
 lib/tests/modules/selectorFunction.nix        | 29 +++++++++++++++++++
 lib/types.nix                                 | 13 +++++++++
 nixos/modules/services/development/hoogle.nix |  1 +
 nixos/modules/services/misc/gitit.nix         |  1 +
 nixos/modules/services/misc/ihaskell.nix      |  1 +
 nixos/modules/services/misc/octoprint.nix     |  1 +
 .../services/x11/window-managers/exwm.nix     |  1 +
 .../services/x11/window-managers/xmonad.nix   |  1 +
 9 files changed, 51 insertions(+)
 create mode 100644 lib/tests/modules/selectorFunction.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b83e1eb7d82d..101ccd16c25a 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -149,6 +149,9 @@ checkConfigOutput "1 2 3 4 5 6 7 8 9 10" config.result ./loaOf-with-long-list.ni
 # Check loaOf with many merges of lists.
 checkConfigOutput "1 2 3 4 5 6 7 8 9 10" config.result ./loaOf-with-many-list-merges.nix
 
+# Check the merge behaviour of the selectorFunction type.
+checkConfigOutput "a b" config.result ./selectorFunction.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/selectorFunction.nix b/lib/tests/modules/selectorFunction.nix
new file mode 100644
index 000000000000..4e8256d73544
--- /dev/null
+++ b/lib/tests/modules/selectorFunction.nix
@@ -0,0 +1,29 @@
+{ lib, config, ... }:
+
+with lib;
+
+{
+  options = {
+    selector = mkOption {
+      default = _pkgs : [];
+      type = types.selectorFunction;
+      description = ''
+        Some descriptive text
+      '';
+    };
+
+    result = mkOption {
+      type = types.str;
+      default = toString (config.selector {
+        a = "a";
+        b = "b";
+        c = "c";
+      });
+    };
+  };
+
+  config = lib.mkMerge [
+    { selector = pkgs: [ pkgs.a ]; }
+    { selector = pkgs: [ pkgs.b ]; }
+  ];
+}
diff --git a/lib/types.nix b/lib/types.nix
index 4d6ac51c8988..041e3f3db1ed 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -465,6 +465,19 @@ rec {
       description = "option set";
     };
 
+    # Function that takes an attribute set (usually containing packages / plugins)
+    # and returns a list containing a selection of the values in this set.
+    # This is most often used for options that specify plugins.
+    selectorFunction = mkOptionType {
+      name = "selectorFunction";
+      description =
+        "function that takes an attribute set and returns a list " +
+        "containing a selection of the values of the input set";
+      check = select: isFunction select;
+      merge = _loc: defs:
+        as: concatMap (select: select as) (getValues defs);
+    };
+
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index 1a98f005602a..d8fc3823a6d2 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -25,6 +25,7 @@ in {
     };
 
     packages = mkOption {
+      type = types.selectorFunction;
       default = hp: [];
       defaultText = "hp: []";
       example = "hp: with hp; [ text lens ]";
diff --git a/nixos/modules/services/misc/gitit.nix b/nixos/modules/services/misc/gitit.nix
index 0025d96bd37b..35e910287d10 100644
--- a/nixos/modules/services/misc/gitit.nix
+++ b/nixos/modules/services/misc/gitit.nix
@@ -42,6 +42,7 @@ let
       };
 
       extraPackages = mkOption {
+        type = types.selectorFunction;
         default = self: [];
         example = literalExample ''
           haskellPackages: [
diff --git a/nixos/modules/services/misc/ihaskell.nix b/nixos/modules/services/misc/ihaskell.nix
index 11597706d0d1..b2107a900aeb 100644
--- a/nixos/modules/services/misc/ihaskell.nix
+++ b/nixos/modules/services/misc/ihaskell.nix
@@ -20,6 +20,7 @@ in
       };
 
       extraPackages = mkOption {
+        type = types.selectorFunction;
         default = self: [];
         example = literalExample ''
           haskellPackages: [
diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
index baa7c3ade52e..f356f3643c7a 100644
--- a/nixos/modules/services/misc/octoprint.nix
+++ b/nixos/modules/services/misc/octoprint.nix
@@ -66,6 +66,7 @@ in
       };
 
       plugins = mkOption {
+        type = types.selectorFunction;
         default = plugins: [];
         defaultText = "plugins: []";
         example = literalExample "plugins: [ m3d-fio ]";
diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index dc1d957c1709..01dae1ce522b 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -25,6 +25,7 @@ in
         description = "Enable an uncustomised exwm configuration.";
       };
       extraPackages = mkOption {
+        type = types.selectorFunction;
         default = self: [];
         example = literalExample ''
           epkgs: [
diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 43de746ab1f1..8c272cdae8a3 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -28,6 +28,7 @@ in
       };
 
       extraPackages = mkOption {
+        type = types.selectorFunction;
         default = self: [];
         defaultText = "self: []";
         example = literalExample ''
