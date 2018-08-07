From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: use functionTo to prevent evaluation errors while merging
Date: Tue, 07 Aug 2018 17:08:05 +0000
Message-ID: <44626.patch.6e99f9fdecb1@nixpkgs.nixlore.dev>
In-Reply-To: <44626@nixpkgs.nixlore.dev>
References: <44626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44626/commits/6e99f9fdecb1f28308c8e0aed0fc851737354864
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch merging options like
services.xserver.windowManager.xmonad.extraPackages
results in the evaluation error:

  error: value is a list while a set was expected, at nixpkgs/lib/options.nix:77:23

With this patch we get the desired merging behaviour that just concatenates the
resulting package lists.
---
 nixos/modules/services/development/hoogle.nix         | 1 +
 nixos/modules/services/misc/gitit.nix                 | 1 +
 nixos/modules/services/misc/ihaskell.nix              | 1 +
 nixos/modules/services/misc/octoprint.nix             | 1 +
 nixos/modules/services/x11/window-managers/xmonad.nix | 1 +
 5 files changed, 5 insertions(+)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index 1a98f005602a..41df6e3c2ec6 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -25,6 +25,7 @@ in {
     };
 
     packages = mkOption {
+      type = with types; functionTo (listOf package);
       default = hp: [];
       defaultText = "hp: []";
       example = "hp: with hp; [ text lens ]";
diff --git a/nixos/modules/services/misc/gitit.nix b/nixos/modules/services/misc/gitit.nix
index 0025d96bd37b..a8624a856151 100644
--- a/nixos/modules/services/misc/gitit.nix
+++ b/nixos/modules/services/misc/gitit.nix
@@ -42,6 +42,7 @@ let
       };
 
       extraPackages = mkOption {
+        type = with types; functionTo (listOf package);
         default = self: [];
         example = literalExample ''
           haskellPackages: [
diff --git a/nixos/modules/services/misc/ihaskell.nix b/nixos/modules/services/misc/ihaskell.nix
index 11597706d0d1..50bc0d006a28 100644
--- a/nixos/modules/services/misc/ihaskell.nix
+++ b/nixos/modules/services/misc/ihaskell.nix
@@ -20,6 +20,7 @@ in
       };
 
       extraPackages = mkOption {
+        type = with types; functionTo (listOf package);
         default = self: [];
         example = literalExample ''
           haskellPackages: [
diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
index baa7c3ade52e..53c0a6a31d8f 100644
--- a/nixos/modules/services/misc/octoprint.nix
+++ b/nixos/modules/services/misc/octoprint.nix
@@ -66,6 +66,7 @@ in
       };
 
       plugins = mkOption {
+        type = with types; functionTo (listOf package);
         default = plugins: [];
         defaultText = "plugins: []";
         example = literalExample "plugins: [ m3d-fio ]";
diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 43de746ab1f1..e9f8a00e8f43 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -28,6 +28,7 @@ in
       };
 
       extraPackages = mkOption {
+        type = with types; functionTo (listOf package);
         default = self: [];
         defaultText = "self: []";
         example = literalExample ''
