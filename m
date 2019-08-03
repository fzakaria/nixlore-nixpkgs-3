From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] emacs-packages: Add overriding capability to emacsPackagesNg
Date: Sat, 03 Aug 2019 22:02:34 +0000
Message-ID: <65874.patch.97a069609f16@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/97a069609f16f64a7291933d56d4c5818f4a0e00
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows overriding the individual package sets composing
emacsPackagesNg.

Example:
```
myEmacsPackages = emacsPackagesNg.override {
  melpaPackages = {};
};
```
---
 .../editors/emacs-modes/elpa-packages.nix     |  2 +-
 .../editors/emacs-modes/org-packages.nix      |  2 +-
 pkgs/top-level/emacs-packages.nix             | 47 +++++++++----------
 3 files changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-packages.nix b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
index 9c08e91af41e..e7ed5a32b652 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
@@ -50,4 +50,4 @@ self:
 
     elpaPackages = super // overrides;
 
-  in elpaPackages // { inherit elpaBuild elpaPackages; }
+  in elpaPackages // { inherit elpaBuild; }
diff --git a/pkgs/applications/editors/emacs-modes/org-packages.nix b/pkgs/applications/editors/emacs-modes/org-packages.nix
index 46b90a52a091..d3ad7fa4093c 100644
--- a/pkgs/applications/editors/emacs-modes/org-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/org-packages.nix
@@ -28,4 +28,4 @@ self:
 
     orgPackages = super // overrides;
 
-  in orgPackages // { inherit orgPackages; }
+  in orgPackages
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 5732e47bf9c2..f8484793299b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -46,7 +46,7 @@ with lib.licenses;
 
 let
 
-  elpaPackages = import ../applications/editors/emacs-modes/elpa-packages.nix {
+  mkElpaPackages = import ../applications/editors/emacs-modes/elpa-packages.nix {
     inherit lib stdenv texinfo;
   };
 
@@ -54,28 +54,16 @@ let
   melpaGeneric = import ../applications/editors/emacs-modes/melpa-packages.nix {
     inherit external lib pkgs;
   };
+  mkMelpaStablePackages = melpaGeneric "stable";
+  mkMelpaPackages = melpaGeneric "unstable";
 
-  melpaStablePackages = self: let
-    m = melpaGeneric "stable" self;
-  in {melpaStablePackages = m;} // m;
-
-  melpaPackages = self: let
-    m = melpaGeneric "unstable" self;
-  in {melpaPackages = m;} // m;
-
-  orgPackages = import ../applications/editors/emacs-modes/org-packages.nix { };
+  mkOrgPackages = import ../applications/editors/emacs-modes/org-packages.nix { };
 
   emacsWithPackages = import ../build-support/emacs/wrapper.nix {
     inherit lib lndir makeWrapper stdenv runCommand;
   };
 
-  packagesFun = self: with self; {
-
-    inherit emacs melpaBuild trivialBuild;
-
-    emacsWithPackages = emacsWithPackages self;
-
-    ## START HERE
+  mkManualPackages = self: with self; {
 
     elisp-ffi = melpaBuild rec {
       pname = "elisp-ffi";
@@ -221,11 +209,20 @@ let
 
   };
 
-in lib.makeScope newScope (self:
-  removeAttrs ({}
-  // elpaPackages self
-  // melpaStablePackages self
-  // melpaPackages self
-  // orgPackages self
-  // packagesFun self) [ "override" "overrideDerivation" ]
-)
+in lib.makeScope newScope (self: lib.makeOverridable ({
+  elpaPackages ? mkElpaPackages self
+  , melpaStablePackages ? mkMelpaStablePackages self
+  , melpaPackages ? mkMelpaPackages self
+  , orgPackages ? mkOrgPackages self
+  , manualPackages ? mkManualPackages self
+}: ({}
+  // elpaPackages // { inherit elpaPackages; }
+  // melpaStablePackages // { inherit melpaStablePackages; }
+  // melpaPackages // { inherit melpaPackages; }
+  // orgPackages // { inherit orgPackages; }
+  // manualPackages
+  // {
+    inherit emacs melpaBuild trivialBuild;
+    emacsWithPackages = emacsWithPackages self;
+  })
+) {})
