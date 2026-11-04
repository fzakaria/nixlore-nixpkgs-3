From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.modules: add commandTree
Date: Wed, 04 Nov 2026 22:10:57 +0000
Message-ID: <583340.patch.9d8655318817@nixpkgs.nixlore.dev>
In-Reply-To: <583340@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340/commits/9d865531881740c0c8fd81bced72a8d74bf75af8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.modules.commandTree { directory, package }` makes a tree of command
modules from the files in `directory`. Each node is a module that
imports its file and sets `package`, and has an attribute for each
subcommand, for example `commandModules.wstunnel.client`.

A node is a functor, because a module that is an attribute set cannot
have other attributes. Thus `lib.attrNames` of a node also gives
`__functor`.

The module that sets `package` has a `key` that contains the store path
of `package`. Thus a consumer can import a node together with its
subcommand, but gets an error for the nodes of two different packages.

Issue: https://github.com/NixOS/nixpkgs/issues/554965

Assisted-by: Claude:claude-opus-5-5
---
 lib/modules.nix                               | 101 ++++++++++++++++++
 lib/tests/modules.sh                          |  14 +++
 lib/tests/modules/command-tree-conflict.nix   |  19 ++++
 lib/tests/modules/command-tree-sub.nix        |  13 +++
 lib/tests/modules/command-tree.nix            |  23 ++++
 lib/tests/modules/command-tree/prog.nix       |   5 +
 lib/tests/modules/command-tree/prog/README    |   1 +
 lib/tests/modules/command-tree/prog/sub.nix   |   5 +
 .../modules/command-tree/prog/sub/subsub.nix  |   5 +
 9 files changed, 186 insertions(+)
 create mode 100644 lib/tests/modules/command-tree-conflict.nix
 create mode 100644 lib/tests/modules/command-tree-sub.nix
 create mode 100644 lib/tests/modules/command-tree.nix
 create mode 100644 lib/tests/modules/command-tree/prog.nix
 create mode 100644 lib/tests/modules/command-tree/prog/README
 create mode 100644 lib/tests/modules/command-tree/prog/sub.nix
 create mode 100644 lib/tests/modules/command-tree/prog/sub/subsub.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 61c70b391604..9e5314e4c8a2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2445,6 +2445,106 @@ let
   importApply =
     modulePath: staticArg: lib.setDefaultModuleLocation modulePath (import modulePath staticArg);
 
+  /**
+    Make a tree of the command line modules of a package.
+
+    `directory` contains a module for each program of the package, in
+    `<program>.nix`, and a module for each subcommand, in
+    `<program>/<subcommand>.nix`. A subcommand of a subcommand is in
+    `<program>/<subcommand>/<subcommand>.nix`, and so on. The module of a
+    subcommand imports the module of its command. The module of a program
+    declares the `package` option.
+
+    The result has an attribute for each program. Each node of the tree is
+    a module that imports its file and sets `package`. The `commands`
+    attribute of a node has a node for each of its subcommands. Thus a
+    consumer can use a node as a module, and `lib.attrNames` of `commands`
+    gives only the names of the subcommands.
+
+    Each node sets `package` in one module that has a `key`, thus a
+    consumer can import a node and its subcommands together. The key
+    contains the store path of `package`, thus the module system gives an
+    error when a consumer imports the nodes of two different packages.
+
+    # Inputs
+
+    Structured function argument
+
+    : `directory`
+
+      : The directory that contains the modules.
+
+      `package`
+
+      : The value of the `package` option.
+
+    # Type
+
+    ```
+    commandTree :: { directory :: Path, package :: Derivation } -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.modules.commandTree` usage example
+
+    ```nix
+    # package.nix
+    passthru.commandModules = lib.modules.commandTree {
+      directory = path + "/modules/generic/pkgs/by-name/ws/wstunnel/commands";
+      package = finalAttrs.finalPackage;
+    };
+
+    # A consumer
+    lib.evalModules {
+      modules = [
+        pkgs.wstunnel.commandModules.wstunnel.commands.client
+        {
+          connectTo = "wss://example.com";
+          settings.local-to-remote = [ "tcp://8080:localhost:80" ];
+        }
+      ];
+    }
+    ```
+
+    :::
+  */
+  commandTree =
+    { directory, package }:
+    let
+      # The key is a name, not a dependency, thus it has no string context.
+      packageModule = {
+        key = "lib.modules.commandTree:${toString directory}:${builtins.unsafeDiscardStringContext (toString package)}";
+        inherit package;
+      };
+
+      # `entries` is the result of `builtins.readDir dir`.
+      tree =
+        dir: entries:
+        lib.genAttrs
+          (map (lib.removeSuffix ".nix") (
+            lib.attrNames (lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) entries)
+          ))
+          (
+            name:
+            let
+              subdir = dir + "/${name}";
+            in
+            {
+              __functor = _: _: {
+                imports = [
+                  (dir + "/${name}.nix")
+                  packageModule
+                ];
+              };
+              commands = tree subdir (
+                if entries.${name} or null == "directory" then builtins.readDir subdir else { }
+              );
+            }
+          );
+    in
+    tree directory (builtins.readDir directory);
+
   /**
     Use this function to import a JSON file as NixOS configuration.
 
@@ -2644,6 +2744,7 @@ private
   #       are just needed by types.nix, but are not meant to be consumed
   #       externally.
   inherit
+    commandTree
     defaultOrderPriority
     defaultOverridePriority
     doRename
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 05e8eec11c4f..f7d31622190c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -367,6 +367,20 @@ checkConfigOutput '"abc"' config.value ./importApply.nix
 # While this is excusable for the disabledModules aspect, it is not for the deduplication of modules.
 checkConfigOutput '"abc"' config.value ./importApply-disabling.nix
 
+# Check commandTree
+# A node imports the modules of its commands and sets `package`.
+checkConfigOutput '^true$' config.prog ./command-tree.nix
+checkConfigOutput '^true$' config.sub ./command-tree.nix
+checkConfigOutput '^true$' config.subsub ./command-tree.nix
+checkConfigOutput '^"a"$' config.package.name ./command-tree.nix
+# `commands` of a node has an attribute for each subcommand. Files that are not modules are not subcommands.
+checkConfigOutput '^\["sub"\]$' config.names ./command-tree.nix
+# A node does not import the modules of its subcommands.
+checkConfigOutput '^true$' config.sub ./command-tree-sub.nix
+checkConfigError "attribute 'subsub' in selection path 'config.subsub' not found" config.subsub ./command-tree-sub.nix
+# The nodes of two different packages conflict.
+checkConfigError 'The option .package. is defined multiple times' config.package ./command-tree-conflict.nix
+
 # Check disabledModules with config definitions and option declarations.
 set -- config.enable ./define-enable.nix ./declare-enable.nix
 checkConfigOutput '^true$' "$@"
diff --git a/lib/tests/modules/command-tree-conflict.nix b/lib/tests/modules/command-tree-conflict.nix
new file mode 100644
index 000000000000..81c5ebd529b1
--- /dev/null
+++ b/lib/tests/modules/command-tree-conflict.nix
@@ -0,0 +1,19 @@
+{ lib, ... }:
+let
+  tree =
+    name:
+    lib.modules.commandTree {
+      directory = ./command-tree;
+      package = {
+        type = "derivation";
+        inherit name;
+        outPath = "/${name}";
+      };
+    };
+in
+{
+  imports = [
+    (tree "a").prog
+    (tree "b").prog.commands.sub
+  ];
+}
diff --git a/lib/tests/modules/command-tree-sub.nix b/lib/tests/modules/command-tree-sub.nix
new file mode 100644
index 000000000000..03483145e158
--- /dev/null
+++ b/lib/tests/modules/command-tree-sub.nix
@@ -0,0 +1,13 @@
+{ lib, ... }:
+{
+  imports = [
+    (lib.modules.commandTree {
+      directory = ./command-tree;
+      package = {
+        type = "derivation";
+        name = "a";
+        outPath = "/a";
+      };
+    }).prog.commands.sub
+  ];
+}
diff --git a/lib/tests/modules/command-tree.nix b/lib/tests/modules/command-tree.nix
new file mode 100644
index 000000000000..023e14397b4a
--- /dev/null
+++ b/lib/tests/modules/command-tree.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+let
+  tree =
+    name:
+    lib.modules.commandTree {
+      directory = ./command-tree;
+      package = {
+        type = "derivation";
+        inherit name;
+        outPath = "/${name}";
+      };
+    };
+in
+{
+  imports = [
+    (tree "a").prog.commands.sub.commands.subsub
+    # Not a conflict: this node sets the same package.
+    (tree "a").prog
+  ];
+  options.names = lib.mkOption {
+    default = lib.attrNames (tree "a").prog.commands;
+  };
+}
diff --git a/lib/tests/modules/command-tree/prog.nix b/lib/tests/modules/command-tree/prog.nix
new file mode 100644
index 000000000000..b8e451076099
--- /dev/null
+++ b/lib/tests/modules/command-tree/prog.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+{
+  options.package = lib.mkOption { type = lib.types.package; };
+  options.prog = lib.mkOption { default = true; };
+}
diff --git a/lib/tests/modules/command-tree/prog/README b/lib/tests/modules/command-tree/prog/README
new file mode 100644
index 000000000000..77c01455ee69
--- /dev/null
+++ b/lib/tests/modules/command-tree/prog/README
@@ -0,0 +1 @@
+Not a module.
diff --git a/lib/tests/modules/command-tree/prog/sub.nix b/lib/tests/modules/command-tree/prog/sub.nix
new file mode 100644
index 000000000000..df5197ee81b6
--- /dev/null
+++ b/lib/tests/modules/command-tree/prog/sub.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+{
+  imports = [ ../prog.nix ];
+  options.sub = lib.mkOption { default = true; };
+}
diff --git a/lib/tests/modules/command-tree/prog/sub/subsub.nix b/lib/tests/modules/command-tree/prog/sub/subsub.nix
new file mode 100644
index 000000000000..83221b1bcfa4
--- /dev/null
+++ b/lib/tests/modules/command-tree/prog/sub/subsub.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+{
+  imports = [ ../sub.nix ];
+  options.subsub = lib.mkOption { default = true; };
+}
