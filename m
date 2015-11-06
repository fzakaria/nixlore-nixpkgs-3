From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] Extract all imports out of pkgsWithOvverrides.
Date: Fri, 06 Nov 2015 22:10:45 +0000
Message-ID: <10851.patch.ad1572c40ba0@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/ad1572c40ba04ba01d1f75a76c97e4bc5f6fcab6
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change add a `packages` argument, such that we can reuse the same
function with a different set of packages.

Moving `defaultPackages` as argument would be needed for writting tests to
ensure that security fixes are applied correctly.
---
 pkgs/top-level/default.nix | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 4de75c2ed57e..7df3282ce07b 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -30,6 +30,16 @@
 
 , crossSystem ? null
 , platform ? null
+
+  # List of paths that are used to build the base channel, which is used as
+  # a reference for security updates.
+, defaultPackages ? {
+    adapters = import ../stdenv/adapters.nix;
+    builders = import ../build-support/trivial-builders.nix;
+    stdenv = import ./stdenv.nix;
+    all = import ./all-packages.nix;
+    aliases = import ./aliases.nix;
+  }
 }:
 
 
@@ -95,31 +105,34 @@ let
   # (un-overridden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  pkgs = pkgsWithOverrides (self: config.packageOverrides or (super: {}));
+  pkgs = pkgsWithOverridesWithPackages (self: config.packageOverrides or (super: {})) defaultPackages;
 
   # Return the complete set of packages, after applying the overrides
   # returned by the `overrider' function (see above).  Warning: this
   # function is very expensive!
-  pkgsWithOverrides = overrider:
+  pkgsWithOverridesWithPackages = overrider: packages:
     let
       stdenvAdapters = self: super:
-        let res = import ../stdenv/adapters.nix self; in res // {
+        let res = packages.adapters self; in res // {
           stdenvAdapters = res;
         };
 
       trivialBuilders = self: super:
-        (import ../build-support/trivial-builders.nix {
+        (packages.builders {
           inherit lib; inherit (self) stdenv; inherit (self.xorg) lndir;
         });
 
-      stdenvDefault = self: super: (import ./stdenv.nix topLevelArguments) {} pkgs;
+      stdenvDefault = self: super: (packages.stdenv topLevelArguments) {} pkgs;
 
-      allPackagesArgs = topLevelArguments // { inherit pkgsWithOverrides; };
+      allPackagesArgs = topLevelArguments // {
+        pkgsWithOverrides = overrider:
+          pkgsWithOverridesWithPackages overrider defaultPackages;
+      };
       allPackages = self: super:
-        let res = import ./all-packages.nix allPackagesArgs res self;
+        let res = packages.all allPackagesArgs res self;
         in res;
 
-      aliases = self: super: import ./aliases.nix super;
+      aliases = self: super: packages.aliases super;
 
       # stdenvOverrides is used to avoid circular dependencies for building
       # the standard build environment. This mechanism uses the override
