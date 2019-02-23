From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] pkgs/top-level: add `config.extraScope` to influence the scope of `callPackage`
Date: Sat, 23 Feb 2019 03:46:44 +0000
Message-ID: <56227.patch.875600e7aa93@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227/commits/875600e7aa934a675ea0ee68ad05c26bb4cdca47
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mechanism is a cheap and simple alternative to overlays for when you
don't want to touch the global scope of `pkgs` but you want to override
scopes of all packages produced by `callPackage`.

For instance:

- you want to make all packages to depend on `libressl` instead of `openssl`,
  but you want to keep the vanilla `openssl` available as `pkgs.openssl`;

- you want to set the default value for some option like `x11Support` for all
  packages all at once.
---
 pkgs/top-level/config.nix  | 41 ++++++++++++++++++++++++++++++++++++++
 pkgs/top-level/default.nix |  1 +
 pkgs/top-level/splice.nix  |  6 +++---
 pkgs/top-level/stage.nix   |  9 ++++++++-
 4 files changed, 53 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 3e0ee42809f5..5287109728e6 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -149,6 +149,47 @@ let
       feature = "run <literal>checkPhase</literal> by default";
     };
 
+    /* callPackage scope */
+
+    extraScope = mkOption {
+      type = types.attrs;
+      default = {};
+      example = literalExample ''
+        {
+          openssl = libressl;
+          libpulseaudio = libcardiacarrest;
+        }
+      '';
+      description = ''
+        Extra scope to supply to all <literal>callPackages</literal> calls.
+
+        This mechanism is a cheap and simple alternative to overlays for when
+        you don't want to touch the global scope of <literal>pkgs</literal> but
+        you want to override scopes of all packages produced by
+        <literal>callPackage</literal>.
+
+        For instance:
+        <itemizedlist>
+          <listitem><para>
+            you want to make all packages to depend on <literal>libressl</literal>
+            instead of <literal>openssl</literal>, but you want to keep the
+            vanilla <literal>openssl</literal> available as
+            <literal>pkgs.openssl</literal>;
+          </para></listitem>
+          <listitem><para>
+            you want to set the default value for some option like
+            <literal>x11Support</literal> for all packages all at
+            once.
+          </para></listitem>
+        </itemizedlist>
+
+        Changing this to a non-default value will void your warranty! That is,
+        at the very least, you will not be able to benefit from Hydra binary
+        cache. It is also entirely possible (likely, even) that your system will
+        not even build.
+      '';
+    };
+
   };
 
 in {
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 075bc431321d..070ec25e606a 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -126,6 +126,7 @@ in let
   # sets. Only apply arguments which no stdenv would want to override.
   allPackages = newArgs: import ./stage.nix ({
     inherit lib nixpkgsFun;
+    inherit (config) extraScope;
   } // newArgs);
 
   boot = import ../stdenv/booter.nix { inherit lib allPackages; };
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ec6ed357c688..34a28ae1e7f4 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -21,7 +21,7 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
+{ lib, pkgs, actuallySplice, extraScope }:
 
 let
 
@@ -126,9 +126,9 @@ in
   # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
   callPackage = pkgs.newScope {};
 
-  callPackages = lib.callPackagesWith splicedPackagesWithXorg;
+  callPackages = lib.callPackagesWith (splicedPackagesWithXorg // extraScope);
 
-  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
+  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extraScope // extra);
 
   # Haskell package sets need this because they reimplement their own
   # `newScope`.
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 629a135be407..cef930608bfa 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -56,6 +56,9 @@
 , # A list of overlays (Additional `self: super: { .. }` customization
   # functions) to be fixed together in the produced package set
   overlays
+
+, # Extra scope for newScope, callPackage, and similar
+  extraScope
 } @args:
 
 let
@@ -87,7 +90,11 @@ let
     inherit (hostPlatform) system;
   };
 
-  splice = self: super: import ./splice.nix lib self (buildPackages != null);
+  splice = self: super: import ./splice.nix {
+    inherit lib extraScope;
+    pkgs = self;
+    actuallySplice = buildPackages != null;
+  };
 
   allPackages = self: super:
     let res = import ./all-packages.nix
