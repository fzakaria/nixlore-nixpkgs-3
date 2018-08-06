From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magit-annex: provide `external.git``
Date: Mon, 06 Aug 2018 11:34:53 +0000
Message-ID: <44552.patch.4e4f01a93212@nixpkgs.nixlore.dev>
In-Reply-To: <44552@nixpkgs.nixlore.dev>
References: <44552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44552/commits/4e4f01a9321253765bfeaa9aa360944ab827dcec
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the code to add the input from the `magit` expression to be
reusable.
---
 .../editors/emacs-modes/melpa-packages.nix         | 14 ++++++++------
 .../editors/emacs-modes/melpa-stable-packages.nix  | 14 ++++++++------
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 56b17a865df8..3b6752cc7159 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -23,6 +23,10 @@ self:
       "swbuff-x" # required dependency swbuff is missing
     ];
 
+    addBuildDepends = pkg: xs: pkg.overrideAttrs (attrs: {
+      nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ xs;
+    });
+
     dontConfigure = pkg: pkg.override (args: {
       melpaBuild = drv: args.melpaBuild (drv // {
         configureScript = "true";
@@ -120,16 +124,14 @@ self:
       # upstream issue: missing file header
       maxframe = markBroken super.maxframe;
 
-      magit =
+      magit = addBuildDepends
         (super.magit.override {
           # version of magit-popup needs to match magit
           # https://github.com/magit/magit/issues/3286
           inherit (self.melpaPackages) magit-popup;
-        }).overrideAttrs (attrs: {
-          # searches for Git at build time
-          nativeBuildInputs =
-            (attrs.nativeBuildInputs or []) ++ [ external.git ];
-        });
+        }) [external.git];
+
+      magit-annex = addBuildDepends super.magit-annex [external.git];
 
       # missing OCaml
       merlin = markBroken super.merlin;
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index f3b77c708a7b..13ad06a8ee03 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -22,6 +22,10 @@ self:
 
     super = imported;
 
+    addBuildDepends = pkg: xs: pkg.overrideAttrs (attrs: {
+      nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ xs;
+    });
+
     dontConfigure = pkg: pkg.override (args: {
       melpaBuild = drv: args.melpaBuild (drv // {
         configureScript = "true";
@@ -140,16 +144,14 @@ self:
       # upstream issue: missing file header
       maxframe = markBroken super.maxframe;
 
-      magit =
+      magit = addBuildDepends
         (super.magit.override {
           # version of magit-popup needs to match magit
           # https://github.com/magit/magit/issues/3286
           inherit (self.melpaStablePackages) magit-popup;
-        }).overrideAttrs (attrs: {
-          # searches for Git at build time
-          nativeBuildInputs =
-            (attrs.nativeBuildInputs or []) ++ [ external.git ];
-        });
+        }) [external.git];
+
+      magit-annex = addBuildDepends super.magit-annex [external.git];
 
       # missing OCaml
       merlin = markBroken super.merlin;
