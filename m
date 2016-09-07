From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] top-level: Cleaned up top-level/stdenv.nix and the way it is called.
Date: Wed, 07 Sep 2016 06:24:20 +0000
Message-ID: <18386.patch.42ff42105779@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/42ff42105779b7a10b456cb4751e794e8abcf532
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more mutual importing between top-level/default.nix and
top-level/stdenv.nix.  Instead of having stdenv.nix import
default.nix, we will have default.nix construct the allPackages
function and pass it as an argument to stdenv.nix.

No more use of misleading names "self" and "super" in stdenv.nix.
Those names have a specific meaning given to them by lib.extend, which
did not apply.

Incorporate all topLevelArguments into allPackages.  Previously,
allPackages used default values for bootStdenv, noSysDirs,
crossSystem, and platform, ignoring the values passed by the user to
default.nix.  That behavior seemed surprising and likely to cause
bugs, so I changed it.

In stdenv.nix, use better indentation to make it clear that there are
four basic ways to choose a stdenv.
---
 pkgs/top-level/default.nix | 12 ++++++++----
 pkgs/top-level/stdenv.nix  | 36 ++++++++++++++----------------------
 2 files changed, 22 insertions(+), 26 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 87813571d9aa..ecdacc37ea58 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -57,8 +57,8 @@ let
   platform = if platform_ != null then platform_
     else config.platform or platformAuto;
 
-  topLevelArguments = {
-    inherit system bootStdenv noSysDirs config crossSystem platform lib;
+  topLevelArgs = {
+    inherit system bootStdenv noSysDirs config crossSystem platform;
   };
 
   # Allow packages to be overridden globally via the `packageOverrides'
@@ -85,9 +85,13 @@ let
           inherit lib; inherit (self) stdenv; inherit (self.xorg) lndir;
         });
 
-      stdenvDefault = self: super: (import ./stdenv.nix topLevelArguments) {} pkgs;
+      stdenvArgs = topLevelArgs // {
+        inherit lib;
+        allPackages = args: import ./. (topLevelArgs // args);
+      };
+      stdenvDefault = self: super: import ./stdenv.nix stdenvArgs;
 
-      allPackagesArgs = topLevelArguments // { inherit pkgsWithOverrides; };
+      allPackagesArgs = topLevelArgs // { inherit lib pkgsWithOverrides; };
       allPackages = self: super:
         let res = import ./all-packages.nix allPackagesArgs res self;
         in res;
diff --git a/pkgs/top-level/stdenv.nix b/pkgs/top-level/stdenv.nix
index 9b8cf5a03092..5e18a96214a8 100644
--- a/pkgs/top-level/stdenv.nix
+++ b/pkgs/top-level/stdenv.nix
@@ -1,31 +1,23 @@
-{ system, bootStdenv, crossSystem, config, platform, lib, ... }:
-self: super:
-
-with super;
+{ system, bootStdenv, noSysDirs, config, crossSystem, platform, lib, allPackages }:
 
 rec {
   allStdenvs = import ../stdenv {
-    inherit system platform config lib;
-    allPackages = args: import ../.. ({ inherit config system; } // args);
+    inherit system allPackages platform config lib;
   };
 
   defaultStdenv = allStdenvs.stdenv // { inherit platform; };
 
   stdenv =
-    if bootStdenv != null then (bootStdenv // {inherit platform;}) else
-      if crossSystem != null then
-        stdenvCross
-      else
-        let
-            changer = config.replaceStdenv or null;
-        in if changer != null then
-          changer {
-            # We import again all-packages to avoid recursivities.
-            pkgs = import ../.. {
-              # We remove packageOverrides to avoid recursivities
-              config = removeAttrs config [ "replaceStdenv" ];
-            };
-          }
-      else
-        defaultStdenv;
+    if bootStdenv != null then
+      bootStdenv // { inherit platform; }
+    else if crossSystem != null then
+      (allPackages { bootStdenv = defaultStdenv; }).stdenvCross
+    else if (config.replaceStdenv or null) != null then
+      config.replaceStdenv {
+        pkgs = allPackages {
+          config = removeAttrs config [ "replaceStdenv" ];
+        };
+      }
+    else
+      defaultStdenv;
 }
