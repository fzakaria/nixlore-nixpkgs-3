From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: introduce `nixpkgs.pkgsFun`, deprecate `nixpkgs.pkgs`
Date: Fri, 08 Mar 2019 08:47:14 +0000
Message-ID: <57067.patch.d7c3aafae043@nixpkgs.nixlore.dev>
In-Reply-To: <57067@nixpkgs.nixlore.dev>
References: <57067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57067/commits/d7c3aafae04363bf0339de6bfce4575a666bbb13
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite what the description of `nixpkgs.pkgs` option said, the
use of `nixpkgs.pkgs` actually produced 2x evaluation slowdown
after a54a799d59f2a4fba2e119e0c42dbe96c2c74a68 because NixOS had
to reevaluate `nixpkgs` to reapply overlays the second time.

The use of `nixpkgs.pkgs` also complicates many things, e.g. why
are `overlays` reapplied, but `configuration` is not? It also
prevents proper `config` type checking via #56227.

`nixpkgs.pkgsFun` approach is much simpler and doesn't have
any of those problems, half of the code in that module can also be
dropped after `nixpkgs.pkgs` option is completely removed.

If such an option is really needed for optimizion purposes of
`nixosTests` or whatever (which I doubt, note that e.g.
NixOps users actually lose on average by using it for above
reasons), it should be made `internal` and hidden from users.
---
 nixos/modules/misc/nixpkgs.nix  | 80 ++++++++++++++++++---------------
 pkgs/top-level/all-packages.nix | 17 ++-----
 2 files changed, 48 insertions(+), 49 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 3a717fddaba2..4443fe2a833b 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -49,64 +49,66 @@ let
     merge = lib.mergeOneOption;
   };
 
-  pkgsType = mkOptionType {
+  pkgsFunType = mkOptionType {
     name = "nixpkgs";
+    description = "An import of nixpkgs";
+    check = lib.isFunction;
+    merge = lib.mergeOneOption;
+  };
+
+  pkgsType = mkOptionType {
+    name = "nixpkgs-evaluated";
     description = "An evaluation of Nixpkgs; the top level attribute set of packages";
     check = builtins.isAttrs;
   };
 
-  defaultPkgs = import ../../.. {
+  defaultPkgs = cfg.pkgsFun {
     inherit (cfg) config overlays localSystem crossSystem;
   };
 
-  finalPkgs = if opt.pkgs.isDefined then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;
+  finalPkgs = if cfg.pkgs != null then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;
 
 in
 
 {
   options.nixpkgs = {
 
-    pkgs = mkOption {
-      defaultText = literalExample
-        ''import "''${nixos}/.." {
-            inherit (cfg) config overlays localSystem crossSystem;
-          }
-        '';
-      type = pkgsType;
-      example = literalExample ''import <nixpkgs> {}'';
+    pkgsFun = mkOption {
+      type = pkgsFunType;
+      default = import ../../..;
+      defaultText = ''import "''${nixos}/.."'';
+      example = literalExample ''import <nixpkgs>'';
       description = ''
-        If set, the pkgs argument to all NixOS modules is the value of
-        this option, extended with <code>nixpkgs.overlays</code>, if
-        that is also set. Either <code>nixpkgs.crossSystem</code> or
-        <code>nixpkgs.localSystem</code> will be used in an assertion
-        to check that the NixOS and Nixpkgs architectures match. Any
-        other options in <code>nixpkgs.*</code>, notably <code>config</code>,
-        will be ignored.
+        A function that evaluates to <code>pkgs</code> argument used
+        by all NixOS modules when applied with <code>config</code>,
+        <code>overlays</code>, <code>localSystem</code> and
+        <code>crossSystem</code>.
 
-        If unset, the pkgs argument to all NixOS modules is determined
-        as shown in the default value for this option.
+        The <code>config</code>, <code>overlays</code>,
+        <code>localSystem</code>, and <code>crossSystem</code> come
+        from this option's siblings.
 
         The default value imports the Nixpkgs source files
         relative to the location of this NixOS module, because
         NixOS and Nixpkgs are distributed together for consistency,
         so the <code>nixos</code> in the default value is in fact a
-        relative path. The <code>config</code>, <code>overlays</code>,
-        <code>localSystem</code>, and <code>crossSystem</code> come
-        from this option's siblings.
-
-        This option can be used by applications like NixOps to increase
-        the performance of evaluation, or to create packages that depend
-        on a container that should be built with the exact same evaluation
-        of Nixpkgs, for example. Applications like this should set
-        their default value using <code>lib.mkDefault</code>, so
-        user-provided configuration can override it without using
-        <code>lib</code>.
+        relative path.
 
         Note that using a distinct version of Nixpkgs with NixOS may
         be an unexpected source of problems. Use this option with care.
       '';
     };
 
+    # TODO: remove after 20.03
+    pkgs = mkOption {
+      type = types.nullOr pkgsType;
+      default = null;
+      example = literalExample ''import <nixpkgs> {}'';
+      description = ''
+        DEPRECATED, please use <option>nixpkgs.pkgsFun</option> instead.
+      '';
+    };
+
     config = mkOption {
       default = {};
       example = literalExample
@@ -223,15 +225,23 @@ in
       pkgs = finalPkgs;
     };
 
+    warnings = optional (cfg.pkgs != null) ''
+      The option `nixpkgs.pkgs` was deprecated, please use `nixpkgs.pkgsFun` instead.
+
+      The use of `nixpkgs.pkgs` produces 2x slowdown for evaluation of your
+      `configuration.nix` because NixOS has to reevaluate `nixpkgs` to reapply
+      overlays the second time.
+    '';
+
     assertions = [
       (
         let
           nixosExpectedSystem =
-            if config.nixpkgs.crossSystem != null
-            then config.nixpkgs.crossSystem.system
-            else config.nixpkgs.localSystem.system;
+            if cfg.crossSystem != null
+            then cfg.crossSystem.system
+            else cfg.localSystem.system;
           nixosOption =
-            if config.nixpkgs.crossSystem != null
+            if cfg.crossSystem != null
             then "nixpkgs.crossSystem"
             else "nixpkgs.localSystem";
           pkgsSystem = finalPkgs.stdenv.targetPlatform.system;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc81833805c0..99f19cf6d639 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22575,15 +22575,9 @@ in
   nixos = configuration:
     (import (pkgs.path + "/nixos/lib/eval-config.nix") {
       inherit (pkgs.stdenv.hostPlatform) system;
-      modules = [(
-                  { lib, ... }: {
-                    config.nixpkgs.pkgs = lib.mkDefault pkgs;
-                  }
-                )] ++ (
-                  if builtins.isList configuration
-                  then configuration
-                  else [configuration]
-                );
+      modules = if builtins.isList configuration
+                then configuration
+                else [configuration];
     }).config.system.build;
 
 
@@ -22623,11 +22617,6 @@ in
         (import ../../nixos/lib/testing.nix {
           inherit (pkgs.stdenv.hostPlatform) system;
           inherit pkgs;
-          extraConfigurations = [(
-            { lib, ... }: {
-              config.nixpkgs.pkgs = lib.mkDefault pkgs;
-            }
-          )];
         });
     in
       test:
