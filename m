From: "Matthijs Steen" <emailmatthijs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:36:49 +0000
Message-ID: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
In-Reply-To: <51894@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894/commits/699df31575e063e29d10bf876bbd6b32aa0af7e4
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix           |  2 +-
 lib/eval-modules.nix      | 59 +++++++++++++++++++++++++++++++++++++++
 lib/modules.nix           | 39 ++++++++++----------------
 nixos/lib/eval-config.nix | 49 ++++++++++++++------------------
 4 files changed, 95 insertions(+), 54 deletions(-)
 create mode 100644 lib/eval-modules.nix

diff --git a/lib/default.nix b/lib/default.nix
index d7a05fec8338..dfc256d68d1f 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -100,7 +100,7 @@ let
       cleanSource sourceByRegex sourceFilesBySuffices
       commitIdFromGitRepo cleanSourceWith pathHasContext
       canCleanSource;
-    inherit (modules) evalModules closeModules unifyModuleSyntax
+    inherit (modules) evalModules evalModules' closeModules unifyModuleSyntax
       applyIfFunction unpackSubmodule packSubmodule mergeModules
       mergeModules' mergeOptionDecls evalOptionValue mergeDefinitions
       pushDownProperties dischargeProperties filterOverrides
diff --git a/lib/eval-modules.nix b/lib/eval-modules.nix
new file mode 100644
index 000000000000..2724aba68f31
--- /dev/null
+++ b/lib/eval-modules.nix
@@ -0,0 +1,59 @@
+callArgs:
+
+let
+  inherit (builtins.foldl' ({ modules, configurers }: m:
+    let
+      match = m: builtins.isAttrs m && m ? configureModules;
+      return = m: {
+        modules = modules ++ [ (removeAttrs m [ "configureModules" ]) ];
+        configurers = configurers ++ [ m.configureModules ];
+      };
+    in if match m then return m else
+    let m' = import m; in if !(builtins.isFunction m || builtins.isAttrs m) && match m'
+    then return (m' // { _file = toString m; key = toString m; })
+    else { modules = modules ++ [ m ]; inherit configurers; }
+  ) { modules = []; configurers = []; } callArgs.modules) modules configurers;
+
+  # Without updating the modules list, the `configureModules` attribute
+  # would not be removed from its module, and it is an invalid option or special attribute,
+  # so it would result in an error.
+  callArgs' = callArgs // { inherit modules; };
+
+  applyConfigureModules = x: if builtins.isFunction x
+    then x callArgs'
+    else callArgs' // x // builtins.listToAttrs (map
+      (name: { inherit name; value = callArgs'.${name} // x.${name}; })
+      (builtins.filter (name: x ? ${name}) [ "args" "specialArgs" ]));
+
+  configArgs = let len = builtins.length configurers; in if len == 1
+    then applyConfigureModules (builtins.head configurers)
+    else if len == 0 then callArgs'
+    else throw "Only one module (the entry point) is allowed to have a 'configureModules' attribute.";
+
+in
+(
+  { modules
+  , prefix ? []
+  , args ? {}
+  , specialArgs ? {}
+  , lib ? import ./.
+  , pkgs ? null
+  , check ? true
+  }:
+  let
+    evalModule = rec {
+      _file = toString ./eval-modules.nix;
+      key = _file;
+      config = lib.mkMerge [
+        { _module = { inherit args check; }; }
+        { _module.args.pkgs = lib.mkIf (pkgs != null) (lib.mkForce pkgs); }
+      ];
+    };
+
+  in lib.evalModules' {
+    inherit prefix;
+    modules = modules ++ [ evalModule ];
+    specialArgs = { modulesPath = toString ../nixos/modules; } // specialArgs // { inherit lib; };
+  }
+)
+(configArgs)
diff --git a/lib/modules.nix b/lib/modules.nix
index 5fb83a4a538c..0858411b39c9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -10,26 +10,20 @@ with lib.types;
 
 rec {
 
-  /* Evaluate a set of modules.  The result is a set of two
+  evalModules = import ./eval-modules.nix;
+
+  /* Evaluate a set of modules. The result is a set of two
      attributes: ‘options’: the nested set of all option declarations,
-     and ‘config’: the nested set of all option values.
-     !!! Please think twice before adding to this argument list! The more
-     that is specified here instead of in the modules themselves the harder
-     it is to transparently move a set of modules to be a submodule of another
-     config (as the proper arguments need to be replicated at each call to
-     evalModules) and the less declarative the module set is. */
-  evalModules = { modules
-                , prefix ? []
-                , # This should only be used for special arguments that need to be evaluated
-                  # when resolving module structure (like in imports). For everything else,
-                  # there's _module.args. If specialArgs.modulesPath is defined it will be
-                  # used as the base path for disabledModules.
-                  specialArgs ? {}
-                , # This would be remove in the future, Prefer _module.args option instead.
-                  args ? {}
-                , # This would be remove in the future, Prefer _module.check option instead.
-                  check ? true
-                }:
+     and ‘config’: the nested set of all option values. */
+  evalModules' =
+    { modules
+    , prefix ? []
+    , # This should only be used for special arguments that need to be evaluated
+      # when resolving module structure (like in imports). For everything else,
+      # there's _module.args. If specialArgs.modulesPath is defined it will be
+      # used as the base path for disabledModules.
+      specialArgs ? {}
+    }:
     let
       # This internal module declare internal options under the `_module'
       # attribute.  These options are fragile, as they are used by the
@@ -49,17 +43,12 @@ rec {
           _module.check = mkOption {
             type = types.bool;
             internal = true;
-            default = check;
             description = "Whether to check whether all option definitions have matching declarations.";
           };
         };
-
-        config = {
-          _module.args = args;
-        };
       };
 
-      closed = closeModules (modules ++ [ internalModule ]) ({ inherit config options lib; } // specialArgs);
+      closed = closeModules (modules ++ [ internalModule ]) ({ inherit config options; } // specialArgs);
 
       options = mergeModules prefix (reverseList (filterModules (specialArgs.modulesPath or "") closed));
 
diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 5f05b037bdde..4e563eceaf2a 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -8,53 +8,46 @@
 # as subcomponents (e.g. the container feature, or nixops if network
 # expressions are ever made modular at the top level) can just use
 # types.submodule instead of using eval-config.nix
-{ # !!! system can be set modularly, would be nice to remove
-  system ? builtins.currentSystem
-, # !!! is this argument needed any more? The pkgs argument can
-  # be set modularly anyway.
-  pkgs ? null
-, # !!! what do we gain by making this configurable?
-  baseModules ? import ../modules/module-list.nix
-, # !!! See comment about args in lib/modules.nix
-  extraArgs ? {}
-, # !!! See comment about args in lib/modules.nix
-  specialArgs ? {}
-, modules
-, # !!! See comment about check in lib/modules.nix
-  check ? true
+# !!! All these arguments can be configured in a modular way
+# via the 'configureModules' attribute.
+{ modules
+, baseModules ? import ../modules/module-list.nix
 , prefix ? []
+, extraArgs ? {}
+, specialArgs ? {}
 , lib ? import ../../lib
+, system ? builtins.currentSystem
+, pkgs ? null
+, check ? true
 }:
 
-let extraArgs_ = extraArgs; pkgs_ = pkgs;
-    extraModules = let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
-                   in if e == "" then [] else [(import e)];
-in
-
 let
+  # These bindings will be shadowed by the rec attrset.
+  extraArgs_ = extraArgs; pkgs_ = pkgs;
+
+  # The option `nixpkgs.system` cannot be set inside `eval-modules.nix`,
+  # because it is dependent on being present in the supplied module list,
+  # which is not always the case for calls to `evalModules`, e.g. for submodules.
   pkgsModule = rec {
-    _file = ./eval-config.nix;
+    _file = toString ./eval-config.nix;
     key = _file;
     config = {
       # Explicit `nixpkgs.system` or `nixpkgs.localSystem` should override
-      # this.  Since the latter defaults to the former, the former should
+      # this. Since the latter defaults to the former, the former should
       # default to the argument. That way this new default could propagate all
       # they way through, but has the last priority behind everything else.
       nixpkgs.system = lib.mkDefault system;
-      _module.args.pkgs = lib.mkIf (pkgs_ != null) (lib.mkForce pkgs_);
     };
   };
 
 in rec {
-
   # Merge the option definitions in all modules, forming the full
   # system configuration.
-  inherit (lib.evalModules {
-    inherit prefix check;
-    modules = modules ++ extraModules ++ baseModules ++ [ pkgsModule ];
+  inherit (import ../../lib/eval-modules.nix {
+    inherit prefix specialArgs lib check;
+    pkgs = pkgs_;
+    modules = modules ++ baseModules ++ [ pkgsModule ];
     args = extraArgs;
-    specialArgs =
-      { modulesPath = builtins.toString ../modules; } // specialArgs;
   }) config options;
 
   # These are the extra arguments passed to every module.  In
