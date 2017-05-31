From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos utils: add common "environment variables" type and functions
Date: Wed, 31 May 2017 20:23:48 +0000
Message-ID: <26287.patch.a8627c6da40e@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/a8627c6da40e574cc338fc3c0d32f599a053e580
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now we had several options that accepted environment variables which had
different types and copied functionality. Two side-effects from this change:

* systemd.service.*.environment.NAME no longer accepts `null`s;
* systemd combines global and service-local variables: for example
  when LD_LIBRARY_PATH is defined both in globalEnvironment and in
  service's environment as a list they are merged together.
---
 nixos/lib/utils.nix                           |  6 ++++++
 nixos/modules/config/shells-environment.nix   | 21 +++++++++----------
 nixos/modules/config/system-environment.nix   |  9 +++-----
 nixos/modules/system/boot/networkd.nix        |  4 ++--
 nixos/modules/system/boot/systemd-nspawn.nix  |  4 ++--
 .../system/boot/systemd-unit-options.nix      |  4 ++--
 nixos/modules/system/boot/systemd.nix         |  9 ++++----
 7 files changed, 29 insertions(+), 28 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 1ef915d40612..77225ea99545 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -25,4 +25,10 @@ rec {
       throw "${shell} is not a shell package"
     else
       shell;
+
+  # Environment attributes type and conversion function.
+  environmentAttrs = with types; attrsOf (either path (either str (listOf str)));
+  makeEnvironmentValue = v: if isList v then concatStringsSep ":" v else v;
+  mergeEnvironment = zipAttrsWith (name: values: if all isList values then concatLists values else last values);
+
 }
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 65f2e5d7af99..5dad377ecfd8 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -16,7 +16,7 @@ let
 
       suffixedVariables =
         flip mapAttrs cfg.profileRelativeEnvVars (envVar: listSuffixes:
-          concatMap (profile: map (suffix: "${profile}${suffix}") listSuffixes) cfg.profiles
+          concatMap (profile: map (suffix: "${profile}${suffix}") (toList listSuffixes)) cfg.profiles
         );
 
       allVariables =
@@ -33,6 +33,7 @@ in
   options = {
 
     environment.variables = mkOption {
+      type = utils.environmentAttrs;
       default = {};
       description = ''
         A set of environment variables used in the global environment.
@@ -41,16 +42,14 @@ in
         strings.  The latter is concatenated, interspersed with colon
         characters.
       '';
-      type = with types; attrsOf (either str (listOf str));
-      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
     };
 
     environment.profiles = mkOption {
+      type = types.listOf types.str;
       default = [];
       description = ''
         A list of profiles used to setup the global environment.
       '';
-      type = types.listOf types.str;
     };
 
     environment.profileRelativeEnvVars = mkOption {
@@ -66,6 +65,7 @@ in
 
     # !!! isn't there a better way?
     environment.extraInit = mkOption {
+      type = types.lines;
       default = "";
       description = ''
         Shell script code called during global environment initialisation
@@ -73,40 +73,40 @@ in
         This code is asumed to be shell-independent, which means you should
         stick to pure sh without sh word split.
       '';
-      type = types.lines;
     };
 
     environment.shellInit = mkOption {
+      type = types.lines;
       default = "";
       description = ''
         Shell script code called during shell initialisation.
         This code is asumed to be shell-independent, which means you should
         stick to pure sh without sh word split.
       '';
-      type = types.lines;
     };
 
     environment.loginShellInit = mkOption {
+      type = types.lines;
       default = "";
       description = ''
         Shell script code called during login shell initialisation.
         This code is asumed to be shell-independent, which means you should
         stick to pure sh without sh word split.
       '';
-      type = types.lines;
     };
 
     environment.interactiveShellInit = mkOption {
+      type = types.lines;
       default = "";
       description = ''
         Shell script code called during interactive shell initialisation.
         This code is asumed to be shell-independent, which means you should
         stick to pure sh without sh word split.
       '';
-      type = types.lines;
     };
 
     environment.shellAliases = mkOption {
+      type = types.attrs; # types.attrsOf types.stringOrPath;
       default = {};
       example = { ll = "ls -l"; };
       description = ''
@@ -114,16 +114,15 @@ in
         this option) to command strings or directly to build outputs. The
         aliases are added to all users' shells.
       '';
-      type = types.attrs; # types.attrsOf types.stringOrPath;
     };
 
     environment.binsh = mkOption {
+      type = types.path;
       default = "${config.system.build.binsh}/bin/sh";
       defaultText = "\${config.system.build.binsh}/bin/sh";
       example = literalExample ''
         "''${pkgs.dash}/bin/dash"
       '';
-      type = types.path;
       visible = false;
       description = ''
         The shell executable that is linked system-wide to
@@ -134,6 +133,7 @@ in
     };
 
     environment.shells = mkOption {
+      type = types.listOf (types.either types.shellPackage types.path);
       default = [];
       example = literalExample "[ pkgs.bashInteractive pkgs.zsh ]";
       description = ''
@@ -141,7 +141,6 @@ in
         No need to mention <literal>/bin/sh</literal>
         here, it is placed into this list implicitly.
       '';
-      type = types.listOf (types.either types.shellPackage types.path);
     };
 
   };
diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index 6011e354ece4..ebac48072696 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -1,6 +1,6 @@
 # This module defines a system-wide environment that will be
 # initialised by pam_env (that is, not only in shells).
-{ config, lib, pkgs, ... }:
+{ config, lib, utils, pkgs, ... }:
 
 with lib;
 
@@ -15,6 +15,7 @@ in
   options = {
 
     environment.sessionVariables = mkOption {
+      type = utils.environmentAttrs;
       default = {};
       description = ''
         A set of environment variables used in the global environment.
@@ -23,8 +24,6 @@ in
         strings.  The latter is concatenated, interspersed with colon
         characters.
       '';
-      type = with types; attrsOf (either str (listOf str));
-      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
     };
 
   };
@@ -33,9 +32,7 @@ in
 
     system.build.pamEnvironment = pkgs.writeText "pam-environment"
        ''
-         ${concatStringsSep "\n" (
-           (mapAttrsToList (n: v: ''${n}="${concatStringsSep ":" v}"'')
-             (zipAttrsWith (const concatLists) ([ (mapAttrs (n: v: [ v ]) cfg.sessionVariables) ]))))}
+         ${concatStringsSep "\n" (mapAttrsToList (n: v: ''${n}="${utils.makeEnvironmentValue v}"'') cfg.sessionVariables)}
        '';
 
   };
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index f96dde153610..6d0a66a028c6 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1,7 +1,7 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, utils, pkgs, ... }:
 
 with lib;
-with import ./systemd-unit-options.nix { inherit config lib; };
+with import ./systemd-unit-options.nix { inherit config lib utils; };
 with import ./systemd-lib.nix { inherit config lib pkgs; };
 
 let
diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 8fa9f8b795e5..cc8d19c9ea10 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -1,7 +1,7 @@
-{ config, lib , pkgs, ...}:
+{ config, lib, utils, pkgs, ...}:
 
 with lib;
-with import ./systemd-unit-options.nix { inherit config lib; };
+with import ./systemd-unit-options.nix { inherit config lib utils; };
 with import ./systemd-lib.nix { inherit config lib pkgs; };
 
 let
diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 9be10a8283ed..cd2107b70cf8 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -1,4 +1,4 @@
-{ config, lib }:
+{ config, lib, utils }:
 
 with lib;
 with import ./systemd-lib.nix { inherit config lib pkgs; };
@@ -198,7 +198,7 @@ in rec {
 
     environment = mkOption {
       default = {};
-      type = types.attrs; # FIXME
+      type = utils.environmentAttrs;
       example = { PATH = "/foo/bar/bin"; LANG = "nl_NL.UTF-8"; };
       description = "Environment variables passed to the service's processes.";
     };
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 00d6d370dd75..478082a25b03 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -2,7 +2,7 @@
 
 with utils;
 with lib;
-with import ./systemd-unit-options.nix { inherit config lib; };
+with import ./systemd-unit-options.nix { inherit config lib utils; };
 with import ./systemd-lib.nix { inherit config lib pkgs; };
 
 let
@@ -326,10 +326,9 @@ let
       text = commonUnitText def +
         ''
           [Service]
-          ${let env = cfg.globalEnvironment // def.environment;
+          ${let env = mergeEnvironment [ cfg.globalEnvironment def.environment ];
             in concatMapStrings (n:
-              let s = optionalString (env."${n}" != null)
-                "Environment=${builtins.toJSON "${n}=${env.${n}}"}\n";
+              let s = "Environment=${builtins.toJSON "${n}=${makeEnvironmentValue env.${n}}"}\n";
               in if stringLength s >= 2048 then throw "The value of the environment variable ‘${n}’ in systemd service ‘${name}.service’ is too long." else s) (attrNames env)}
           ${if def.reloadIfChanged then ''
             X-ReloadIfChanged=true
@@ -524,7 +523,7 @@ in
     };
 
     systemd.globalEnvironment = mkOption {
-      type = types.attrs;
+      type = utils.environmentAttrs;
       default = {};
       example = { TZ = "CET"; };
       description = ''
