From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Move the fix-point from pkgsWithOverridesWithPackages to pkgs, and add the unfix prefix to functions.
Date: Fri, 06 Nov 2015 22:10:47 +0000
Message-ID: <10851.patch.e0efe6c178a8@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/e0efe6c178a88799e3869ba7f1cd04177b633776
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 46075fbda42a..4896065bbe1e 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -105,15 +105,15 @@ let
   # (un-overridden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  pkgs = pkgsWithPackages defaultPackages;
+  pkgs = lib.fix' (unfixPkgsWithPackages defaultPackages);
 
-  pkgsWithPackages =
-    pkgsWithOverridesWithPackages (self: config.packageOverrides or (super: {}));
+  unfixPkgsWithPackages =
+    unfixPkgsWithOverridesWithPackages (self: config.packageOverrides or (super: {}));
 
   # Return the complete set of packages, after applying the overrides
   # returned by the `overrider' function (see above).  Warning: this
   # function is very expensive!
-  pkgsWithOverridesWithPackages = overrider: packages:
+  unfixPkgsWithOverridesWithPackages = overrider: packages:
     let
       stdenvAdapters = self: super:
         let res = packages.adapters self; in res // {
@@ -129,7 +129,7 @@ let
 
       allPackagesArgs = topLevelArguments // {
         pkgsWithOverrides = overrider:
-          pkgsWithOverridesWithPackages overrider defaultPackages;
+          lib.fix' (unfixPkgsWithOverridesWithPackages overrider defaultPackages);
       };
       allPackages = self: super:
         let res = packages.all allPackagesArgs res self;
@@ -151,14 +151,13 @@ let
       customOverrides = self: super:
         lib.optionalAttrs (bootStdenv == null) (overrider self super);
     in
-      lib.fix' (
-        lib.extends customOverrides (
-          lib.extends stdenvOverrides (
-            lib.extends aliases (
-              lib.extends allPackages (
-                lib.extends stdenvDefault (
-                  lib.extends trivialBuilders (
-                    lib.extends stdenvAdapters (
-                      self: {}))))))));
+      lib.extends customOverrides (
+        lib.extends stdenvOverrides (
+          lib.extends aliases (
+            lib.extends allPackages (
+              lib.extends stdenvDefault (
+                lib.extends trivialBuilders (
+                  lib.extends stdenvAdapters (
+                    self: {})))))));
 in
   pkgs
