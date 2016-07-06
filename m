From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] gnustep: fixup descriptions, remove punctuation
Date: Wed, 06 Jul 2016 20:14:14 +0000
Message-ID: <16762.patch.a8befcb79699@nixpkgs.nixlore.dev>
In-Reply-To: <16762@nixpkgs.nixlore.dev>
References: <16762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16762/commits/a8befcb79699f973c35766d4f066f199ec50dc13
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on @joachifm's review. Reworded description in each of
GNUstep's attributes.
---
 pkgs/development/libraries/gnustep/back/default.nix             | 2 +-
 pkgs/development/libraries/gnustep/base/default.nix             | 2 +-
 pkgs/development/libraries/gnustep/gorm/default.nix             | 2 +-
 pkgs/development/libraries/gnustep/gui/default.nix              | 2 +-
 pkgs/development/libraries/gnustep/gworkspace/default.nix       | 2 +-
 pkgs/development/libraries/gnustep/make/default.nix             | 2 +-
 pkgs/development/libraries/gnustep/projectcenter/default.nix    | 2 +-
 .../development/libraries/gnustep/systempreferences/default.nix | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/gnustep/back/default.nix b/pkgs/development/libraries/gnustep/back/default.nix
index c6915279aa04..8e11a2862841 100644
--- a/pkgs/development/libraries/gnustep/back/default.nix
+++ b/pkgs/development/libraries/gnustep/back/default.nix
@@ -17,6 +17,6 @@ gsmakeDerivation {
   };
   buildInputs = [ cairo base gui freetype pkgconfig x11 ];
   meta = {
-    description = "GNUstep-back is a generic backend for GNUstep.";
+    description = "A generic backend for GNUstep";
   };
 }
diff --git a/pkgs/development/libraries/gnustep/base/default.nix b/pkgs/development/libraries/gnustep/base/default.nix
index 7f3c54fbf514..6c2385b546d6 100644
--- a/pkgs/development/libraries/gnustep/base/default.nix
+++ b/pkgs/development/libraries/gnustep/base/default.nix
@@ -33,6 +33,6 @@ gsmakeDerivation {
   ];
   patches = [ ./fixup-paths.patch ];
   meta = {
-    description = "GNUstep-base is an implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa.";
+    description = "An implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
   };
 }
diff --git a/pkgs/development/libraries/gnustep/gorm/default.nix b/pkgs/development/libraries/gnustep/gorm/default.nix
index 65101867d69d..5075ec5500c1 100644
--- a/pkgs/development/libraries/gnustep/gorm/default.nix
+++ b/pkgs/development/libraries/gnustep/gorm/default.nix
@@ -12,6 +12,6 @@ gsmakeDerivation {
   buildInputs = [ base back gui ];
 
   meta = {
-    description = "Gorm stands for Graphical Object Relationship Modeller and is an easy-to-use interface designer for GNUstep";
+    description = "Graphical Object Relationship Modeller is an easy-to-use interface designer for GNUstep";
   };
 }
diff --git a/pkgs/development/libraries/gnustep/gui/default.nix b/pkgs/development/libraries/gnustep/gui/default.nix
index 6463297b0627..a28fef8f3d99 100644
--- a/pkgs/development/libraries/gnustep/gui/default.nix
+++ b/pkgs/development/libraries/gnustep/gui/default.nix
@@ -11,6 +11,6 @@ gsmakeDerivation {
   buildInputs = [ base ];
   patches = [ ./fixup-all.patch ];
   meta = {
-    description = "GNUstep-gui is a GUI class library of GNUstep.";
+    description = "A GUI class library of GNUstep";
   };
 }
diff --git a/pkgs/development/libraries/gnustep/gworkspace/default.nix b/pkgs/development/libraries/gnustep/gworkspace/default.nix
index 7aa61c67f840..431341c08289 100644
--- a/pkgs/development/libraries/gnustep/gworkspace/default.nix
+++ b/pkgs/development/libraries/gnustep/gworkspace/default.nix
@@ -19,6 +19,6 @@ gsmakeDerivation {
   buildInputs = [ back base gui system_preferences ];
   configureFlags = [ "--with-inotify" ];
   meta = {
-    description = "GWorkspace is a workspace manager for GNUstep";
+    description = "A workspace manager for GNUstep";
   };
 }
diff --git a/pkgs/development/libraries/gnustep/make/default.nix b/pkgs/development/libraries/gnustep/make/default.nix
index 953aa20e066a..42ac3972c758 100644
--- a/pkgs/development/libraries/gnustep/make/default.nix
+++ b/pkgs/development/libraries/gnustep/make/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   patches = [ ./fixup-paths.patch ];
   setupHook = ./setup-hook.sh;
   meta = {
-    description = "GNUstep-make is a build manager for GNUstep.";
+    description = "A build manager for GNUstep";
 
     homepage = http://gnustep.org/;
 
diff --git a/pkgs/development/libraries/gnustep/projectcenter/default.nix b/pkgs/development/libraries/gnustep/projectcenter/default.nix
index 5c54accb6cff..abfdac1e7afb 100644
--- a/pkgs/development/libraries/gnustep/projectcenter/default.nix
+++ b/pkgs/development/libraries/gnustep/projectcenter/default.nix
@@ -18,6 +18,6 @@ gsmakeDerivation {
   propagatedBuildInputs = [ base back gui gnumake gdb gorm ];
   
   meta = {
-    description = "ProjectCenter is GNUstep's integrated development environment (IDE) and allows a rapid development and easy managment of ProjectCenter running on GNUstep applications, tools and frameworks.";
+    description = "GNUstep's integrated development environment";
   };
 }
diff --git a/pkgs/development/libraries/gnustep/systempreferences/default.nix b/pkgs/development/libraries/gnustep/systempreferences/default.nix
index bf2ed64a85c8..2bc4f688184a 100644
--- a/pkgs/development/libraries/gnustep/systempreferences/default.nix
+++ b/pkgs/development/libraries/gnustep/systempreferences/default.nix
@@ -12,6 +12,6 @@ gsmakeDerivation {
   buildInputs = [ back base gui ];
 #  propagatedBuildInputs = [ gnustep_back gnustep_base gnustep_gui ];
   meta = {
-    description = "System Preferences allows to manage the settings of many aspects of the GNUstep environment and its applications";
+    description = "The settings manager for the GNUstep environment and its applications";
   };
 }
