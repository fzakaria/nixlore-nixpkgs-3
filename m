From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] Create a very much working :) wrapGApps function
Date: Sun, 12 Apr 2020 20:50:59 +0000
Message-ID: <85103.patch.1e1464e731b8@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/1e1464e731b8c0c78923d68e98ace2158c77c6b1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix  |  5 ++++-
 pkgs/top-level/all-packages.nix | 12 ++++++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 0ee518413c42..9dd650e99120 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -2,12 +2,14 @@
 , symlinkJoin
 , jq
 , makeWrapper
+, extraPkgsByOverride ? []
 }:
 
 pkgList:
 
 let
   wrapper = {
+    extraPkgs ? [],
     extraMakeWrapperArgs ? ""
   }:
   let
@@ -36,7 +38,8 @@ let
           pkgsFound
       ) pkgs;
     # allInputs = builtins.trace "allinputs is ${builtins.toJSON (getAllInputs pkgList [])}" (getAllInputs pkgList []);
-    allInputs = lib.lists.flatten (getAllInputs pkgList []);
+    allPkgs = (lib.lists.flatten pkgList) ++ extraPkgsByOverride ++ extraPkgs;
+    allInputs = lib.lists.flatten (getAllInputs allPkgs []);
     # filter out of all the inputs the packages with the propagateEnv attribute
     envPkgs = builtins.filter (
       pkg:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8659e9ae56f8..214a1a3eca03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -662,7 +662,7 @@ in
   arandr = callPackage ../tools/X11/arandr { };
 
   arandr-newly-unwrapped = arandr.override { wrapGAppsHook = null; };
-  arandr-newly-wrapped = wrapGeneric [ arandr-newly-unwrapped ] { };
+  arandr-newly-wrapped = wrapGApps arandr-newly-unwrapped { };
 
   inherit (callPackages ../servers/nosql/arangodb {
     stdenv = gcc8Stdenv;
@@ -22277,7 +22277,15 @@ in
 
   wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
 
-  wrapGeneric = callPackage ../build-support/neowrap.nix { }; # not actually a package
+  wrapGeneric = callPackage ../build-support/neowrap.nix {};
+  wrapGApps = wrapGeneric.override {
+    extraPkgsByOverride = [
+      dconf
+      librsvg
+      pango
+      atk
+    ];
+  };
 
   neovim-unwrapped = callPackage ../applications/editors/neovim {
     lua =
