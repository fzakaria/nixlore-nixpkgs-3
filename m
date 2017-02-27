From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] mkLibsForQt5: remove kdeFrameworks attribute
Date: Mon, 27 Feb 2017 14:20:39 +0000
Message-ID: <23239.patch.e39a4597ce3e@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239/commits/e39a4597ce3eb209b1d3672cc0433785df93db88
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/default.nix           | 14 ++++++++------
 pkgs/top-level/all-packages.nix                    |  8 ++++----
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index a4e64aaee41e..cb73bbddda7e 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -24,16 +24,18 @@ existing packages here and modify it as necessary.
 
 */
 
-{ pkgs, debug ? false }:
+{
+  stdenv, lib, makeSetupHook, makeWrapper, fetchurl, buildEnv,
+  callPackage,
+  debug ? false
+}:
 
 let
 
-  inherit (pkgs) lib makeSetupHook stdenv;
-
   mirror = "mirror://kde";
-  srcs = import ./srcs.nix { inherit (pkgs) fetchurl; inherit mirror; };
+  srcs = import ./srcs.nix { inherit fetchurl mirror; };
 
-  packages = self: with self; {
+  packages = rec {
 
     kdeDerivation = args:
       let
@@ -69,7 +71,7 @@ let
       });
 
     kdeWrapper = import ./kde-wrapper.nix {
-      inherit (pkgs) stdenv lib makeWrapper buildEnv;
+      inherit stdenv lib makeWrapper buildEnv;
     };
 
     attica = callPackage ./attica.nix {};
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76bca8050525..bb9f348e87ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9336,12 +9336,12 @@ with pkgs;
   qt5ct = libsForQt5.callPackage ../tools/misc/qt5ct { };
 
   mkLibsForQt5 = self: with self;
-    let kdeFrameworks =
-          import ../development/libraries/kde-frameworks { inherit pkgs; } self;
+    let kdeFrameworks = import ../development/libraries/kde-frameworks {
+          inherit stdenv lib makeSetupHook makeWrapper fetchurl buildEnv;
+          inherit (self) callPackage;
+        };
     in {
 
-    inherit kdeFrameworks;
-
     accounts-qt = callPackage ../development/libraries/accounts-qt { };
 
     fcitx-qt5 = callPackage ../tools/inputmethods/fcitx/fcitx-qt5.nix { };
