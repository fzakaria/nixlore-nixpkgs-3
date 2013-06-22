From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/47] Make Nix automatically use the 'newest' emacsPackage available.
Date: Sat, 22 Jun 2013 00:05:01 +0000
Message-ID: <664.patch.fa01591b5d8a@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/fa01591b5d8a674bb9173453d8d591eab465ea64
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix | 34 +++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index eee8365c9882..a81ead429129 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -10,7 +10,7 @@ let
   # Legacy emacs packages (not yet built via package.el). lowPrio
   # because there might be newer releases in the generated package
   # list.
-  otherPackages = pkgs.lib.mapAttrs (name: value: pkgs.lib.lowPrio value) {
+  otherPackages = {
     autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
     bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
     cedet = callPackage ../applications/editors/emacs-modes/cedet { };
@@ -63,8 +63,30 @@ let
     sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };
     xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
   };
-in otherPackages // (import ./emacs-packages-generated.nix {
-  inherit buildEmacsPackage;
-  inherit fetchurl;
-  inherit otherPackages;
-})
+  generatedPackages = (import ./emacs-packages-generated.nix {
+    inherit buildEmacsPackage;
+    inherit fetchurl;
+    inherit otherPackages;
+  });
+  hasAttr = builtins.hasAttr;
+  getAttr = builtins.getAttr;
+  versionOlder = pkgs.lib.versionOlder;
+  getVersion = pkgs.lib.getVersion;
+in
+# Merge generated and manual packages, then update older versions etc.
+pkgs.lib.mapAttrs (name: value:
+let
+  generatedVersion = if (hasAttr name otherPackages)
+    then
+      getVersion (getAttr name generatedPackages)
+    else
+      null;
+  otherVersion = getVersion value;
+in
+  if (generatedVersion != null &&
+      versionOlder otherVersion generatedVersion)
+    then
+      getAttr name generatedPackages
+    else
+      value) (generatedPackages // otherPackages)
+  
