From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/modules/generic: add command-line module
Date: Wed, 04 Nov 2026 22:10:56 +0000
Message-ID: <583340.patch.db6f36f11248@nixpkgs.nixlore.dev>
In-Reply-To: <583340@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340/commits/db6f36f1124805818dba5e018eca962c24b00959
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the `argv`, `flags` and `flagFormat` options of modular services
to `lib/modules/generic/command-line.nix`, available as
`lib.genericModules.command-line`. The module is not specific to a module
class, thus a package can use it to give its command line to all
consumers: modular services, wrappers, Home Manager and others.

The module takes a `prefix` argument through `lib.modules.importApply`.
Modular services use `[ "process" ]`. Thus `options.process.reloadCommand`
stays available to the reload assertion.

Add the `executable` option. When it is set, it is the first entry of
`argv`.

Issue: https://github.com/NixOS/nixpkgs/issues/554965

Assisted-by: Claude:claude-opus-5-5
---
 lib/default.nix                      |   1 +
 lib/modules/generic/command-line.nix | 190 +++++++++++++++++++++++++++
 lib/services/service.nix             | 135 +------------------
 lib/services/test.nix                |  27 ++++
 4 files changed, 219 insertions(+), 134 deletions(-)
 create mode 100644 lib/modules/generic/command-line.nix

diff --git a/lib/default.nix b/lib/default.nix
index c7bc8d04be75..b5b0b3d24ed2 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -96,6 +96,7 @@ let
       genericModules = {
         meta-maintainers = ./modules/generic/meta-maintainers.nix;
         assertions = ./modules/generic/assertions.nix;
+        command-line = ./modules/generic/command-line.nix;
       };
 
       # Eval-time filesystem handling
diff --git a/lib/modules/generic/command-line.nix b/lib/modules/generic/command-line.nix
new file mode 100644
index 000000000000..0a7b9af1a2c7
--- /dev/null
+++ b/lib/modules/generic/command-line.nix
@@ -0,0 +1,190 @@
+# Non-module arguments (`lib.modules.importApply`)
+{
+  # Attribute path of the options. Modular services use `[ "process" ]`.
+  prefix ? [ ],
+}:
+
+# The command line of a program, in a module that is not specific to a module
+# class. A module of a program sets `flags` from the options of the program, and
+# a consumer (a modular service, a wrapper, ...) reads `argv`.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  cfg = lib.getAttrFromPath prefix config;
+  opts = lib.getAttrFromPath prefix options;
+
+  # Paths are interpolated rather than `toString`ed on purpose: interpolation
+  # copies the path into the store, so the resulting argument still resolves on
+  # the machine that runs the program. `toString` would yield the path of the
+  # source tree the configuration was evaluated from, which is not there at
+  # runtime.
+  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
+
+  # `executable` is the first argument. This priority is lower than that of
+  # `lib.mkBefore` (500).
+  executablePriority = 0;
+
+  # `argv` and `flags` share a single `lib.mkOrder` space, so flags need a
+  # priority. This one sits between `lib.modules.defaultOrderPriority` (1000,
+  # what an unadorned `argv` definition gets) and `lib.mkAfter` (1500): plain
+  # flags follow plain `argv` entries, while `lib.mkAfter` on `argv` still lands
+  # after the flags. See the `flags` option description.
+  unadornedFlagPriority = 1250;
+
+  # `attrListWith` re-emits every flag wrapped in `lib.mkOrder`, using
+  # `lib.modules.defaultOrderPriority` for flags that carried no ordering
+  # property of their own. Rewrite exactly that priority; anything else is an
+  # explicit `lib.mkOrder` from the user and is passed through verbatim.
+  atFlagPriority =
+    def:
+    if def.value._type or null == "order" && def.value.priority == lib.modules.defaultOrderPriority then
+      def // { value = lib.mkOrder unadornedFlagPriority def.value.content; }
+    else
+      def;
+in
+{
+  _class = null;
+
+  options = lib.setAttrByPath prefix {
+    executable = mkOption {
+      type = types.nullOr pathOrStr;
+      default = null;
+      example = lib.literalExpression "lib.getExe config.package";
+      description = ''
+        Path of the program to start.
+
+        When set, it is the first entry of `argv`, at `lib.mkOrder ${toString executablePriority}`.
+        Thus it comes before the `argv` entries that use `lib.mkBefore`.
+        When `null`, set the program in `argv`.
+      '';
+    };
+
+    argv = mkOption {
+      type = types.listOf pathOrStr;
+      example = lib.literalExpression ''[ (lib.getExe config.package) "--nobackground" ]'';
+      description = ''
+        Command filename and arguments of the program.
+        This is a raw command-line that should not contain any shell escaping.
+        If expansion of environmental variables is required then use
+        a shell script or `importas` from `pkgs.execline`.
+
+        When `executable` is set, it is merged into `argv` as the first entry.
+        When `flags` are set, the arguments rendered from them are merged into
+        `argv`. See `flags` for how the two are ordered against each other.
+      '';
+    };
+
+    flagFormat = mkOption {
+      type = types.functionTo (types.attrsOf types.anything);
+      default = name: {
+        option = name;
+        sep = null;
+        explicitBool = false;
+      };
+      defaultText = lib.literalExpression ''
+        name: {
+          option = name;
+          sep = null;
+          explicitBool = false;
+        }
+      '';
+      description = ''
+        Function mapping flag names to option format specs
+        for `lib.cli.toCommandLine`.
+
+        Receives the flag name and returns `{ option, sep, explicitBool, formatArg? }`.
+      '';
+      example = lib.literalExpression ''
+        name: {
+          option = name;
+          sep = "=";
+          explicitBool = false;
+        }
+      '';
+    };
+
+    flags = mkOption {
+      type = types.attrListWith {
+        elemType = types.nullOr (
+          types.oneOf [
+            types.bool
+            types.int
+            # `pathOrStr`, not `types.path`: `lib.cli.toCommandLine` renders
+            # values with `lib.generators.mkValueStringDefault`, which has no
+            # case for paths and would abort.
+            pathOrStr
+          ]
+        );
+        asAttrs = true;
+      };
+      default = { };
+      description = ''
+        Flags to pass to the program.
+        The key is the flag name (e.g. `"--port"`), the value is the flag value.
+
+        Each `name = value` pair is rendered via `lib.cli.toCommandLine`
+        using `flagFormat`.
+
+        - `null`: the flag is omitted (regardless of `flagFormat`)
+        - bool: rendered per `flagFormat.explicitBool`
+          - `explicitBool = false` (default): `true` emits the bare flag,
+            `false` is omitted
+          - `explicitBool = true`: both `true` and `false` are rendered as
+            explicit arguments via `flagFormat.formatArg`
+        - string / path / int: rendered as the option's argument, joined to the
+          option name per `flagFormat.sep` and stringified by
+          `flagFormat.formatArg`
+
+        To pass the same flag multiple times, use the list form with
+        repeated keys, e.g.
+        `[ { "--host" = "a"; } { "--host" = "b"; } ]`.
+
+        The rendered arguments are merged into `argv`, so `argv` and `flags`
+        share a single `lib.mkOrder` space:
+
+        - A flag with no ordering property of its own is placed at priority
+          1250, between `lib.modules.defaultOrderPriority` (1000, which is
+          what an unadorned `argv` definition gets) and `lib.mkAfter` (1500).
+          Plain flags therefore follow the command name and any other plain
+          `argv` arguments.
+        - `lib.mkAfter` on `argv` still lands after the flags, which is how
+          trailing positional arguments are expressed.
+        - `lib.mkOrder` on a flag is honoured verbatim against `argv`, so a
+          sub-command can be placed between two groups of flags.
+
+        Because 1250 is substituted for flags that carry no ordering property,
+        `lib.mkOrder 1000` on a flag is indistinguishable from leaving that
+        flag unadorned. To order a flag around plain `argv` entries, pick a
+        priority next to 1000, such as 999 or 1001.
+      '';
+      example = lib.literalExpression ''
+        {
+          "--port" = "8080";
+          "--verbose" = true;
+          # ordered ahead of the unadorned flags above
+          "--config" = lib.mkOrder 1100 "/etc/foo.conf";
+        }
+        # or, for repeated flags:
+        [
+          { "--host" = "localhost"; }
+          { "--host" = "0.0.0.0"; }
+        ]
+      '';
+    };
+  };
+
+  config = lib.setAttrByPath prefix {
+    argv = lib.mkMerge [
+      (lib.mkIf (cfg.executable != null) (lib.mkOrder executablePriority [ cfg.executable ]))
+      (lib.modules.mapDefinitionValue (attr: lib.cli.toCommandLine cfg.flagFormat attr) (
+        lib.mkMerge (map atFlagPriority opts.flags.valueMeta.definitions)
+      ))
+    ];
+  };
+}
diff --git a/lib/services/service.nix b/lib/services/service.nix
index b344075e4c33..d7f8e3b9f848 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -12,31 +12,6 @@
 }:
 let
   inherit (lib) mkEnableOption mkOption types;
-
-  # Paths are interpolated rather than `toString`ed on purpose: interpolation
-  # copies the path into the store, so the resulting argument still resolves on
-  # the machine that runs the service. `toString` would yield the path of the
-  # source tree the configuration was evaluated from, which is not there at
-  # runtime.
-  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
-
-  # `argv` and `flags` share a single `lib.mkOrder` space, so flags need a
-  # priority. This one sits between `lib.modules.defaultOrderPriority` (1000,
-  # what an unadorned `argv` definition gets) and `lib.mkAfter` (1500): plain
-  # flags follow plain `argv` entries, while `lib.mkAfter` on `argv` still lands
-  # after the flags. See the `flags` option description.
-  unadornedFlagPriority = 1250;
-
-  # `attrListWith` re-emits every flag wrapped in `lib.mkOrder`, using
-  # `lib.modules.defaultOrderPriority` for flags that carried no ordering
-  # property of their own. Rewrite exactly that priority; anything else is an
-  # explicit `lib.mkOrder` from the user and is passed through verbatim.
-  atFlagPriority =
-    def:
-    if def.value._type or null == "order" && def.value.priority == lib.modules.defaultOrderPriority then
-      def // { value = lib.mkOrder unadornedFlagPriority def.value.content; }
-    else
-      def;
 in
 {
   # https://nixos.org/manual/nixos/unstable/#modular-services
@@ -44,6 +19,7 @@ in
   imports = [
     ../modules/generic/meta-maintainers.nix
     ../modules/generic/assertions.nix
+    (lib.modules.importApply ../modules/generic/command-line.nix { prefix = [ "process" ]; })
     (lib.modules.importApply ./config-data.nix { inherit pkgs; })
   ];
   options = {
@@ -65,111 +41,6 @@ in
       visible = "shallow";
     };
     process = {
-      argv = mkOption {
-        type = types.listOf pathOrStr;
-        example = lib.literalExpression ''[ (lib.getExe config.package) "--nobackground" ]'';
-        description = ''
-          Command filename and arguments for starting this service.
-          This is a raw command-line that should not contain any shell escaping.
-          If expansion of environmental variables is required then use
-          a shell script or `importas` from `pkgs.execline`.
-
-          When `flags` are set, the arguments rendered from them are merged into
-          `argv`. See `flags` for how the two are ordered against each other.
-        '';
-      };
-
-      flagFormat = mkOption {
-        type = types.functionTo (types.attrsOf types.anything);
-        default = name: {
-          option = name;
-          sep = null;
-          explicitBool = false;
-        };
-        description = ''
-          Function mapping flag names to option format specs
-          for `lib.cli.toCommandLine`.
-
-          Receives the flag name and returns `{ option, sep, explicitBool, formatArg? }`.
-        '';
-        example = lib.literalExpression ''
-          name: {
-            option = name;
-            sep = "=";
-            explicitBool = false;
-          }
-        '';
-      };
-
-      flags = mkOption {
-        type = types.attrListWith {
-          elemType = types.nullOr (
-            types.oneOf [
-              types.bool
-              types.int
-              # `pathOrStr`, not `types.path`: `lib.cli.toCommandLine` renders
-              # values with `lib.generators.mkValueStringDefault`, which has no
-              # case for paths and would abort.
-              pathOrStr
-            ]
-          );
-          asAttrs = true;
-        };
-        default = { };
-        description = ''
-          Flags to pass to the service process.
-          The key is the flag name (e.g. `"--port"`), the value is the flag value.
-
-          Each `name = value` pair is rendered via `lib.cli.toCommandLine`
-          using `flagFormat`.
-
-          - `null`: the flag is omitted (regardless of `flagFormat`)
-          - bool: rendered per `flagFormat.explicitBool`
-            - `explicitBool = false` (default): `true` emits the bare flag,
-              `false` is omitted
-            - `explicitBool = true`: both `true` and `false` are rendered as
-              explicit arguments via `flagFormat.formatArg`
-          - string / path / int: rendered as the option's argument, joined to the
-            option name per `flagFormat.sep` and stringified by
-            `flagFormat.formatArg`
-
-          To pass the same flag multiple times, use the list form with
-          repeated keys, e.g.
-          `[ { "--host" = "a"; } { "--host" = "b"; } ]`.
-
-          The rendered arguments are merged into `argv`, so `argv` and `flags`
-          share a single `lib.mkOrder` space:
-
-          - A flag with no ordering property of its own is placed at priority
-            1250, between `lib.modules.defaultOrderPriority` (1000, which is
-            what an unadorned `argv` definition gets) and `lib.mkAfter` (1500).
-            Plain flags therefore follow the command name and any other plain
-            `argv` arguments.
-          - `lib.mkAfter` on `argv` still lands after the flags, which is how
-            trailing positional arguments are expressed.
-          - `lib.mkOrder` on a flag is honoured verbatim against `argv`, so a
-            sub-command can be placed between two groups of flags.
-
-          Because 1250 is substituted for flags that carry no ordering property,
-          `lib.mkOrder 1000` on a flag is indistinguishable from leaving that
-          flag unadorned. To order a flag around plain `argv` entries, pick a
-          priority next to 1000, such as 999 or 1001.
-        '';
-        example = lib.literalExpression ''
-          {
-            "--port" = "8080";
-            "--verbose" = true;
-            # ordered ahead of the unadorned flags above
-            "--config" = lib.mkOrder 1100 "/etc/foo.conf";
-          }
-          # or, for repeated flags:
-          [
-            { "--host" = "localhost"; }
-            { "--host" = "0.0.0.0"; }
-          ]
-        '';
-      };
-
       reloadSignal = mkOption {
         type = types.nullOr types.str;
         default = null;
@@ -221,9 +92,5 @@ in
     process.reloadCommand = lib.mkIf (config.process.reloadSignal != null) (
       lib.mkDefault "${pkgs.coreutils}/bin/kill -${config.process.reloadSignal} $MAINPID"
     );
-
-    process.argv = lib.modules.mapDefinitionValue (
-      attr: lib.cli.toCommandLine config.process.flagFormat attr
-    ) (lib.mkMerge (map atFlagPriority options.process.flags.valueMeta.definitions));
   };
 }
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 624e34ff855e..c5f4d4eea2a1 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -124,6 +124,17 @@ let
           ];
         };
       };
+      # `executable` comes before `argv` entries that use `lib.mkBefore`.
+      executable = {
+        process = {
+          executable = ./test.nix;
+          argv = lib.mkMerge [
+            [ "plain" ]
+            (lib.mkBefore [ "before" ])
+          ];
+          flags."--name" = "example";
+        };
+      };
       # `argv` and `flags` share one `lib.mkOrder` space.
       flagsOrdering = {
         process = {
@@ -283,6 +294,22 @@ let
             assertions = [ ];
             warnings = [ ];
           };
+          executable = {
+            process = {
+              argv = [
+                "${./test.nix}"
+                "before"
+                "plain"
+                "--name"
+                "example"
+              ];
+              reloadCommand = null;
+              reloadSignal = null;
+            };
+            services = { };
+            assertions = [ ];
+            warnings = [ ];
+          };
           flagsOrdering = {
             process = {
               argv = [
