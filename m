From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/47] Check if Emacs is >=24 in when trying to build a package.el package.
Date: Sat, 22 Jun 2013 00:04:29 +0000
Message-ID: <664.patch.02201ec2ab09@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/02201ec2ab091438e3448821a6d84dfb044db0b0
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-23/default.nix       |  3 ++-
 pkgs/applications/editors/emacs-24/default.nix       |  3 ++-
 .../editors/emacs-modes/package-el/default.nix       | 12 ++++++++----
 pkgs/top-level/emacs-packages.nix                    |  1 +
 4 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs-23/default.nix b/pkgs/applications/editors/emacs-23/default.nix
index 7b1ecf9d2fe3..5ab081d3515d 100644
--- a/pkgs/applications/editors/emacs-23/default.nix
+++ b/pkgs/applications/editors/emacs-23/default.nix
@@ -8,7 +8,8 @@ assert (libXft != null) -> libpng != null;	# probably a bug
 assert stdenv.isDarwin -> libXaw != null;	# fails to link otherwise
 
 stdenv.mkDerivation rec {
-  name = "emacs-23.4";
+  version = "23.4";
+  name = "emacs-${version}";
 
   builder = ./builder.sh;
 
diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index b98da985bc4b..bbd424f2a8d0 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -9,7 +9,8 @@ assert (libXft != null) -> libpng != null;	# probably a bug
 assert stdenv.isDarwin -> libXaw != null;	# fails to link otherwise
 
 stdenv.mkDerivation rec {
-  name = "emacs-24.3";
+  version = "24.3";
+  name = "emacs-${version}";
 
   builder = ./builder.sh;
 
diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 7756f119f24a..e39d82d203fc 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -5,13 +5,17 @@ args @ { name, src, deps ? [], flags ? [], ... }:
 with stdenv.lib;
 
 let
-  requireName = (builtins.parseDrvName name).name;
-  packageFile = concatStringsSep "." [name (last (splitString "." src.name))];
+  packageElSupported = if (versionOlder emacs.version "24")
+    then throw "Building package.el packages is only supported on Emacs >= 24"
+    else true;
+  packageFile = if packageElSupported
+    then concatStringsSep "." [name (last (splitString "." src.name))]
+    else "";
 in
 stdenv.mkDerivation ({
-
   unpackPhase = ''
-    # This is actually a hack. `
+    # This is actually a hack. package.el needs the correct filename,
+    # not a nix-store filename.
     cp -v ${src} ${packageFile};
   '';
 
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 74a1f40323b2..0f1cc12d80c3 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -4,6 +4,7 @@ let
   fetchurl = pkgs.fetchurl;
 in
 rec {
+  # Function to build package.el packages.
   buildEmacsPackage = import ../applications/editors/emacs-modes/package-el {
     inherit stdenv;
     inherit emacs;
