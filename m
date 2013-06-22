From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/47] Simplify Emacs' package attribute sets
Date: Sat, 22 Jun 2013 00:05:02 +0000
Message-ID: <664.patch.1a114d2fc6f5@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/1a114d2fc6f566d9bc0e25c44147691904ee965b
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/all-packages.nix   |  4 +--
 pkgs/top-level/emacs-packages.nix | 57 ++++++++++++++++---------------
 2 files changed, 31 insertions(+), 30 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53263d108c3c..19cfc8eb1528 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7347,11 +7347,11 @@ let
       else stdenv;
   };
 
-  makeEmacsPackages = emacs: self: import ./emacs-packages.nix {
+  makeEmacsPackages = emacs: self: (import ./emacs-packages.nix {
     inherit pkgs;
     inherit emacs;
     callPackage = newScope self;
-  };
+  }).allPackages;
 
   emacs23Packages = (makeEmacsPackages emacs23 pkgs.emacs23Packages);
   emacs24Packages = (makeEmacsPackages emacs24 pkgs.emacs24Packages);
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a81ead429129..9dd188e9e09e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1,12 +1,39 @@
 { pkgs, emacs, callPackage }:
 let
   stdenv = pkgs.stdenv;
-  fetchurl = pkgs.fetchurl;
   # Function to build package.el packages.
   buildEmacsPackage = import ../applications/editors/emacs-modes/package-el {
     inherit stdenv;
     inherit emacs;
   };
+in rec {
+  inherit (builtins) hasAttr getAttr;
+  inherit (pkgs.lib) versionOlder getVersion;
+  inherit (pkgs) fetchurl;
+
+  generatedPackages = (import ./emacs-packages-generated.nix {
+    inherit buildEmacsPackage;
+    inherit fetchurl;
+    inherit otherPackages;
+  });
+
+  # Merge generated and manual packages, then update older versions etc.
+  allPackages = pkgs.lib.mapAttrs (name: value:
+    let
+      generatedVersion = if (hasAttr name generatedPackages)
+        then
+          getVersion (getAttr name generatedPackages)
+        else
+          null;
+      otherVersion = getVersion value;
+    in
+      if (generatedVersion != null &&
+          versionOlder otherVersion generatedVersion)
+        then
+          getAttr name generatedPackages
+        else
+          value) (generatedPackages // otherPackages);
+
   # Legacy emacs packages (not yet built via package.el). lowPrio
   # because there might be newer releases in the generated package
   # list.
@@ -63,30 +90,4 @@ let
     sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };
     xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
   };
-  generatedPackages = (import ./emacs-packages-generated.nix {
-    inherit buildEmacsPackage;
-    inherit fetchurl;
-    inherit otherPackages;
-  });
-  hasAttr = builtins.hasAttr;
-  getAttr = builtins.getAttr;
-  versionOlder = pkgs.lib.versionOlder;
-  getVersion = pkgs.lib.getVersion;
-in
-# Merge generated and manual packages, then update older versions etc.
-pkgs.lib.mapAttrs (name: value:
-let
-  generatedVersion = if (hasAttr name otherPackages)
-    then
-      getVersion (getAttr name generatedPackages)
-    else
-      null;
-  otherVersion = getVersion value;
-in
-  if (generatedVersion != null &&
-      versionOlder otherVersion generatedVersion)
-    then
-      getAttr name generatedPackages
-    else
-      value) (generatedPackages // otherPackages)
-  
+}
