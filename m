From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] Removed a hack in pkgs/top-level/default.nix in that caused lots of native derivations (e.g. gcc) to change when crossSystem is specified.
Date: Wed, 07 Sep 2016 06:24:21 +0000
Message-ID: <18386.patch.b245b76c719a@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/b245b76c719ab87f606f40ab020fe90d2c2a6554
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A common sense principle of the crossSystem argument is that its value
should not affect the native derivations.

Instead of using that hack, we use a smarter stdenvOverrides system
that allows us to just change the nativeDrvs while leaving the
crossDrvs alone.

NOTE: Someone should do the same thing for the Darwin stdenv if
they want to cross-compile things on Darwin.
---
 lib/customisation.nix         | 33 +++++++++++++++++++++++++++++++++
 pkgs/stdenv/linux/default.nix | 21 ++++++---------------
 pkgs/top-level/default.nix    | 12 ++++--------
 3 files changed, 43 insertions(+), 23 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index efe82d786600..cfbccd528005 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -183,4 +183,37 @@ rec {
         };
     in self;
 
+  /* Use this if you want to override the native derivation of a
+     package without affecting the cross derivation.
+
+     It converts a set like
+
+       let nativeDrv = origNativeDrv
+           crossDrv = origCrossDrv
+       in nativeDrv // {inherit crossDrv nativeDrv; }
+
+     to a set where the nativeDrv has been replaced with a new
+     derivation but the crossDrv is the same as before.
+
+     Note: if the old derivation does not have a crossDrv, the
+     set returned by this function will have a crossDrv attribute that
+     should not be evaluated because it will result in an error.
+     If that is a problem, this function can be changed to ommit
+     the crossDrv attribute in that situation. */
+  overrideNativeDrv = newNativeDrv: old:
+    let
+      nativeDrv = newNativeDrv;
+      crossDrv = old.crossDrv;
+    in nativeDrv // { inherit crossDrv nativeDrv; };
+
+  /* Given a list of attribute names (strings), a set of new packages,
+     and a set of old packages, produces a set that maps the specified
+     attributes to derivations that have the native derivation from the
+     new set but the cross derivation (crossDrv) from the old set. */
+  overrideNativeDrvs = attrs: newPkgs: oldPkgs:
+    let f = (attr: {
+      name = attr;
+      value = overrideNativeDrv newPkgs.${attr} oldPkgs.${attr};
+    });
+    in builtins.listToAttrs (map f attrs);
 }
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e3aeafe178d3..dc8cf68e0e3f 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -284,22 +284,13 @@ rec {
       shellPackage = stage4.pkgs.bash;
     };
 
-    /* outputs TODO
-    allowedRequisites = with stage4.pkgs;
-      [ gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
-        glibc gnumake gnused gnutar gnugrep gnupatch patchelf attr acl
-        paxctl zlib pcre linuxHeaders ed gcc gcc.cc libsigsegv
-      ];
-      */
+    overrides = lib.overrideNativeDrvs [
+      "attr" "acl" "bash" "binutils" "bzip2" "coreutils" "diffutils"
+      "findutils" "gawk" "gcc" "glibc" "gnugrep" "gnumake" "gnused"
+      "gnutar" "gnupatch" "gzip" "patchelf" "paxctl" "pcre" "xz"
+      "zlib"
+    ] stage4.pkgs;
 
-    overrides = pkgs: {
-      gcc = cc;
-
-      inherit (stage4.pkgs)
-        gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
-        glibc gnumake gnused gnutar gnugrep gnupatch patchelf
-        attr acl paxctl zlib pcre;
-    };
   };
 
 }
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ecdacc37ea58..49c7eddb6454 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -98,15 +98,11 @@ let
 
       aliases = self: super: import ./aliases.nix super;
 
-      # stdenvOverrides is used to avoid circular dependencies for building
-      # the standard build environment. This mechanism uses the override
-      # mechanism to implement some staged compilation of the stdenv.
-      #
-      # We don't want stdenv overrides in the case of cross-building, or
-      # otherwise the basic overridden packages will not be built with the
-      # crossStdenv adapter.
+      # stdenvOverrides is used to avoid having multiple of versions
+      # of certain dependencies that were used in bootstrapping the
+      # standard environment.
       stdenvOverrides = self: super:
-        lib.optionalAttrs (crossSystem == null && super.stdenv ? overrides)
+        lib.optionalAttrs (super.stdenv ? overrides)
           (super.stdenv.overrides super);
 
       customOverrides = self: super:
