From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] all-packages: hide lib functions behind let binding
Date: Mon, 19 Nov 2018 20:08:07 +0000
Message-ID: <50776.patch.389977c6d4de@nixpkgs.nixlore.dev>
In-Reply-To: <50776@nixpkgs.nixlore.dev>
References: <50776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50776/commits/389977c6d4de9e67aceca173d5f5f71c7a1f2460
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids exposing them in nix-env -qa
---
 .../git-and-tools/default.nix                 |  4 +--
 pkgs/development/beam-modules/lib.nix         | 10 +++----
 pkgs/development/compilers/llvm/4/default.nix |  6 ++--
 pkgs/development/compilers/llvm/5/default.nix |  6 ++--
 pkgs/development/compilers/llvm/6/default.nix |  6 ++--
 pkgs/development/compilers/llvm/7/default.nix |  6 ++--
 pkgs/development/compilers/rust/default.nix   |  4 +--
 pkgs/games/dwarf-fortress/default.nix         |  6 ++--
 pkgs/os-specific/bsd/default.nix              |  4 +--
 .../tools/typesetting/tex/texlive/default.nix |  1 -
 pkgs/top-level/all-packages.nix               | 28 ++++++++-----------
 pkgs/top-level/coq-packages.nix               |  4 +--
 pkgs/top-level/java-packages.nix              |  4 +--
 pkgs/top-level/python-packages.nix            |  2 +-
 14 files changed, 43 insertions(+), 48 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index c99ae18ff527..76a39f21b4d3 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -28,7 +28,7 @@ let
 
   ghq = callPackage ./ghq { };
 
-  git = appendToName "minimal" gitBase;
+  git = lib.appendToName "minimal" gitBase;
 
   git-absorb = callPackage ./git-absorb {
     inherit (darwin.apple_sdk.frameworks) Security;
@@ -47,7 +47,7 @@ let
   };
 
   # Git with SVN support, but without GUI.
-  gitSVN = lowPrio (appendToName "with-svn" (gitBase.override {
+  gitSVN = lib.lowPrio (lib.appendToName "with-svn" (gitBase.override {
     svnSupport = true;
   }));
 
diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
index db40c47794fa..6a207da75d3e 100644
--- a/pkgs/development/beam-modules/lib.nix
+++ b/pkgs/development/beam-modules/lib.nix
@@ -1,4 +1,4 @@
-{ pkgs, stdenv }:
+{ pkgs, lib }:
 
 rec {
 
@@ -7,7 +7,7 @@ rec {
   callPackageWith = autoArgs: fn: args:
     let
       f = if pkgs.lib.isFunction fn then fn else import fn;
-      auto = builtins.intersectAttrs (stdenv.lib.functionArgs f) autoArgs;
+      auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
     in f (auto // args);
 
   callPackage = callPackageWith pkgs;
@@ -31,7 +31,7 @@ rec {
       builder = callPackage ../../development/interpreters/erlang/generic-builder.nix args;
     in
       callPackage drv {
-        mkDerivation = pkgs.makeOverridable builder;
+        mkDerivation = lib.makeOverridable builder;
       };
 
   /* Uses generic-builder to evaluate provided drv containing Elixir version
@@ -52,7 +52,7 @@ rec {
       builder = callPackage ../interpreters/elixir/generic-builder.nix args;
     in
       callPackage drv {
-        mkDerivation = pkgs.makeOverridable builder;
+        mkDerivation = lib.makeOverridable builder;
       };
 
   /* Uses generic-builder to evaluate provided drv containing Elixir version
@@ -73,7 +73,7 @@ rec {
       builder = callPackage ../interpreters/lfe/generic-builder.nix args;
     in
       callPackage drv {
-        mkDerivation = pkgs.makeOverridable builder;
+        mkDerivation = lib.makeOverridable builder;
       };
 
 }
diff --git a/pkgs/development/compilers/llvm/4/default.nix b/pkgs/development/compilers/llvm/4/default.nix
index 9651dbb72f4d..1631ffad541e 100644
--- a/pkgs/development/compilers/llvm/4/default.nix
+++ b/pkgs/development/compilers/llvm/4/default.nix
@@ -1,4 +1,4 @@
-{ lowPrio, newScope, pkgs, stdenv, cmake, libstdcxxHook
+{ newScope, pkgs, stdenv, cmake, libstdcxxHook
 , libxml2, python, isl, fetchurl, overrideCC, wrapCCWith
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
@@ -27,12 +27,12 @@ let
       inherit clang-tools-extra_src;
     };
 
-    llvm-manpages = lowPrio (tools.llvm.override {
+    llvm-manpages = stdenv.lib.lowPrio (tools.llvm.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
 
-    clang-manpages = lowPrio (tools.clang-unwrapped.override {
+    clang-manpages = stdenv.lib.lowPrio (tools.clang-unwrapped.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
index 68ee80fa7a62..0f884ceec0bf 100644
--- a/pkgs/development/compilers/llvm/5/default.nix
+++ b/pkgs/development/compilers/llvm/5/default.nix
@@ -1,4 +1,4 @@
-{ lowPrio, newScope, pkgs, stdenv, cmake, libstdcxxHook
+{ lib, newScope, pkgs, stdenv, cmake, libstdcxxHook
 , libxml2, python, isl, fetchurl, overrideCC, wrapCCWith
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
@@ -34,12 +34,12 @@ let
       inherit clang-tools-extra_src;
     };
 
-    llvm-manpages = lowPrio (tools.llvm.override {
+    llvm-manpages = lib.lowPrio (tools.llvm.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
 
-    clang-manpages = lowPrio (tools.clang-unwrapped.override {
+    clang-manpages = lib.lowPrio (tools.clang-unwrapped.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
diff --git a/pkgs/development/compilers/llvm/6/default.nix b/pkgs/development/compilers/llvm/6/default.nix
index 5ee551f6b6b1..933dc6edbc47 100644
--- a/pkgs/development/compilers/llvm/6/default.nix
+++ b/pkgs/development/compilers/llvm/6/default.nix
@@ -1,4 +1,4 @@
-{ lowPrio, newScope, pkgs, stdenv, cmake, libstdcxxHook
+{ newScope, pkgs, stdenv, cmake, libstdcxxHook
 , libxml2, python, isl, fetchurl, overrideCC, wrapCCWith
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
@@ -34,12 +34,12 @@ let
       inherit clang-tools-extra_src;
     };
 
-    llvm-manpages = lowPrio (tools.llvm.override {
+    llvm-manpages = stdenv.lib.lowPrio (tools.llvm.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
 
-    clang-manpages = lowPrio (tools.clang-unwrapped.override {
+    clang-manpages = stdenv.lib.lowPrio (tools.clang-unwrapped.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
index 5446f1b362a9..24fda91a4d7f 100644
--- a/pkgs/development/compilers/llvm/7/default.nix
+++ b/pkgs/development/compilers/llvm/7/default.nix
@@ -1,4 +1,4 @@
-{ lowPrio, newScope, pkgs, stdenv, cmake, libstdcxxHook
+{ newScope, pkgs, stdenv, cmake, libstdcxxHook
 , libxml2, python, isl, fetchurl, overrideCC, wrapCCWith
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
@@ -34,12 +34,12 @@ let
       inherit clang-tools-extra_src;
     };
 
-    llvm-manpages = lowPrio (tools.llvm.override {
+    llvm-manpages = stdenv.lib.lowPrio (tools.llvm.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
 
-    clang-manpages = lowPrio (tools.clang-unwrapped.override {
+    clang-manpages = stdenv.lib.lowPrio (tools.clang-unwrapped.override {
       enableManpages = true;
       python = pkgs.python;  # don't use python-boot
     });
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index a925127596d5..3e442e10f4a4 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, callPackage, recurseIntoAttrs, makeRustPlatform, llvm, fetchurl
+{ stdenv, callPackage, makeRustPlatform, llvm, fetchurl
 , CoreFoundation, Security
 , targets ? []
 , targetToolchains ? []
@@ -6,7 +6,7 @@
 }:
 
 let
-  rustPlatform = recurseIntoAttrs (makeRustPlatform (callPackage ./bootstrap.nix {}));
+  rustPlatform = makeRustPlatform (callPackage ./bootstrap.nix {});
   version = "1.30.0";
   cargoVersion = "1.30.0";
   src = fetchurl {
diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
index 88a6d72bc485..b828992c6914 100644
--- a/pkgs/games/dwarf-fortress/default.nix
+++ b/pkgs/games/dwarf-fortress/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, stdenv, stdenvNoCC, gccStdenv, lib, recurseIntoAttrs }:
+{ pkgs, stdenv, stdenvNoCC, gccStdenv, lib }:
 
 # To whomever it may concern:
 #
@@ -99,12 +99,12 @@ let
     dwarf-fortress-full = callPackage ./lazy-pack.nix {
       inherit df-games versionToName latestVersion;
     };
-    
+
     soundSense = callPackage ./soundsense.nix { };
 
     legends-browser = callPackage ./legends-browser {};
 
-    themes = recurseIntoAttrs (callPackage ./themes {
+    themes = lib.recurseIntoAttrs (callPackage ./themes {
       stdenv = stdenvNoCC;
     });
 
diff --git a/pkgs/os-specific/bsd/default.nix b/pkgs/os-specific/bsd/default.nix
index a75c132b55a2..82c2a3fdad8c 100644
--- a/pkgs/os-specific/bsd/default.nix
+++ b/pkgs/os-specific/bsd/default.nix
@@ -1,5 +1,5 @@
-{ callPackages, recurseIntoAttrs }:
+{ callPackages, lib }:
 
 rec {
-  netbsd = recurseIntoAttrs (callPackages ./netbsd {});
+  netbsd = lib.recurseIntoAttrs (callPackages ./netbsd {});
 }
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 4904a60822a0..69ce03dd2e9e 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -6,7 +6,6 @@
 , callPackage, ghostscriptX, harfbuzz, poppler_min
 , makeWrapper, python, ruby, perl
 , useFixedHashes ? true
-, recurseIntoAttrs
 }:
 let
   # various binaries (compiled)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb9c48ef09fa..636fd4cb0c0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10,11 +10,19 @@ self: pkgs:
 
 with pkgs;
 
-{
+let
+
+  inherit (lib) lowPrio hiPrio appendToName makeOverridable stringsWithDeps
+                recurseIntoAttrs;
+
+in {
 
   # Allow callPackage to fill in the pkgs argument
   inherit pkgs;
 
+  ### Helper functions.
+  inherit lib config;
+
   # A stdenv capable of building 32-bit binaries.  On x86_64-linux,
   # it uses GCC compiled with multilib support; on i686-linux, it's
   # just the plain stdenv.
@@ -41,18 +49,6 @@ with pkgs;
   # For convenience, allow callers to get the path to Nixpkgs.
   path = ../..;
 
-
-  ### Helper functions.
-  inherit lib config;
-
-  inherit (lib) lowPrio hiPrio appendToName makeOverridable;
-
-  # Applying this to an attribute set will cause nix-env to look
-  # inside the set for derivations.
-  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
-
-  stringsWithDeps = lib.stringsWithDeps;
-
   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
   AAAAAASomeThingsFailToEvaluate = throw ''
     Please be informed that this pseudo-package is not the only part of
@@ -4575,9 +4571,9 @@ with pkgs;
       pam = if stdenv.isLinux then pam else null;
     };
 
-  openssh_hpn = pkgs.appendToName "with-hpn" (openssh.override { hpnSupport = true; });
+  openssh_hpn = appendToName "with-hpn" (openssh.override { hpnSupport = true; });
 
-  openssh_gssapi = pkgs.appendToName "with-gssapi" (openssh.override {
+  openssh_gssapi = appendToName "with-gssapi" (openssh.override {
     withGssapiPatches = true;
   });
 
@@ -14997,7 +14993,7 @@ with pkgs;
 
   # In nixos, you can set systemd.package = pkgs.systemd_with_lvm2 to get
   # LVM2 working in systemd.
-  systemd_with_lvm2 = pkgs.appendToName "with-lvm2" (pkgs.lib.overrideDerivation pkgs.systemd (p: {
+  systemd_with_lvm2 = appendToName "with-lvm2" (pkgs.lib.overrideDerivation pkgs.systemd (p: {
       postInstall = p.postInstall + ''
         cp "${pkgs.lvm2}/lib/systemd/system-generators/"* $out/lib/systemd/system-generators
       '';
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 2084140c3fd8..8d84d1320c7b 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -1,4 +1,4 @@
-{ lib, callPackage, newScope, recurseIntoAttrs, ocamlPackages_4_05 }:
+{ lib, callPackage, newScope, ocamlPackages_4_05 }:
 
 let
   mkCoqPackages' = self: coq:
@@ -6,7 +6,7 @@ let
       inherit callPackage coq;
       coqPackages = self;
 
-      contribs = recurseIntoAttrs
+      contribs = lib.recurseIntoAttrs
         (callPackage ../development/coq-modules/contribs {});
 
       autosubst = callPackage ../development/coq-modules/autosubst {};
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 73ed6bf9162c..9da95043503f 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -1,4 +1,4 @@
-{ pkgs }:
+{ pkgs, lib }:
 
 with pkgs;
 
@@ -8,7 +8,7 @@ let
 in {
   inherit mavenbuild fetchMaven;
 
-  mavenPlugins = recurseIntoAttrs (callPackage ../development/java-modules/mavenPlugins.nix { });
+  mavenPlugins = lib.recurseIntoAttrs (callPackage ../development/java-modules/mavenPlugins.nix { });
 
   inherit (callPackage ../development/java-modules/eclipse/aether-util.nix { inherit fetchMaven; })
     aetherUtil_0_9_0_M2;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5a0d57a2d51..a70faafc5977 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1094,7 +1094,7 @@ in {
   bugzilla = callPackage ../development/python-modules/bugzilla { };
 
   buildbot = callPackage ../development/python-modules/buildbot { };
-  buildbot-plugins = pkgs.recurseIntoAttrs (callPackage ../development/python-modules/buildbot/plugins.nix { });
+  buildbot-plugins = recurseIntoAttrs (callPackage ../development/python-modules/buildbot/plugins.nix { });
   buildbot-ui = self.buildbot.withPlugins (with self.buildbot-plugins; [ www ]);
   buildbot-full = self.buildbot.withPlugins (with self.buildbot-plugins; [ www console-view waterfall-view grid-view wsgi-dashboards ]);
   buildbot-worker = callPackage ../development/python-modules/buildbot/worker.nix { };
