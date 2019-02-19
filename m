From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: avoid xorg build dependency
Date: Tue, 19 Feb 2019 20:58:55 +0000
Message-ID: <56066.patch.26660a47decd@nixpkgs.nixlore.dev>
In-Reply-To: <56066@nixpkgs.nixlore.dev>
References: <56066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56066/commits/26660a47decd4dcc7c4bda147175a472abf988be
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/wrapper.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix      |  1 -
 pkgs/top-level/emacs-packages.nix    |  4 ++--
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index e161daffbd37..8bd94a03d742 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -32,7 +32,7 @@ in customEmacsPackages.emacsWithPackages (epkgs: [ epkgs.evil epkgs.magit ])
 
 */
 
-{ lib, lndir, makeWrapper, runCommand, stdenv }: self:
+{ lib, makeWrapper, runCommand, stdenv }: self:
 
 with lib; let inherit (self) emacs; in
 
@@ -47,13 +47,13 @@ in
 
 stdenv.mkDerivation {
   name = (appendToName "with-packages" emacs).name;
-  nativeBuildInputs = [ emacs lndir makeWrapper ];
+  nativeBuildInputs = [ emacs makeWrapper ];
   inherit emacs explicitRequires;
 
   # Store all paths we want to add to emacs here, so that we only need to add
   # one path to the load lists
   deps = runCommand "emacs-packages-deps"
-   { inherit explicitRequires lndir emacs; }
+   { inherit explicitRequires emacs; }
    ''
      findInputsOld() {
          local pkg="$1"; shift
@@ -105,7 +105,10 @@ stdenv.mkDerivation {
 
        # Add the path to the search path list, but only if it exists
        if [[ -d "$pkg/$origin_path" ]]; then
-         $lndir/bin/lndir -silent "$pkg/$origin_path" "$out/$dest_path"
+         for i in `cd "$pkg/$origin_path" && find . -not -type d | cut -c 3-` ; do
+           install -d `dirname "$out/$dest_path/$i"`
+           ln -sf "$pkg/$origin_path/$i" "$out/$dest_path/$i"
+         done
        fi
      }
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dd4e5465bda..46471555b3df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16917,7 +16917,6 @@ in
     inherit lib newScope stdenv;
     inherit fetchFromGitHub fetchgit fetchhg fetchurl fetchpatch;
     inherit emacs texinfo makeWrapper runCommand writeText;
-    inherit (xorg) lndir;
 
     trivialBuild = callPackage ../build-support/emacs/trivial.nix {
       inherit emacs;
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9151975bec75..9c70e1de0860 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -34,7 +34,7 @@
 
 { lib, newScope, stdenv, fetchurl, fetchgit, fetchFromGitHub, fetchhg, fetchpatch, runCommand, writeText
 
-, emacs, texinfo, lndir, makeWrapper
+, emacs, texinfo, makeWrapper
 , trivialBuild
 , melpaBuild
 
@@ -60,7 +60,7 @@ let
   orgPackages = import ../applications/editors/emacs-modes/org-packages.nix { };
 
   emacsWithPackages = import ../build-support/emacs/wrapper.nix {
-    inherit lib lndir makeWrapper stdenv runCommand;
+    inherit lib makeWrapper stdenv runCommand;
   };
 
   packagesFun = self: with self; {
