From: "William Giokas" <1007380@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: Move optional packages to mercurialFull
Date: Thu, 09 Jul 2015 22:43:15 +0000
Message-ID: <8730.patch.695ce1c746ca@nixpkgs.nixlore.dev>
In-Reply-To: <8730@nixpkgs.nixlore.dev>
References: <8730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8730/commits/695ce1c746cab15355d4009e179c2f2b88209c0f
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things like gui support and git support are now only included if
explicitly overridden, using the gitSupport and hg-git/dulwich flags, or
using the preset mercurialFull package.

This allows mercurial to build on osx again.
---
 .../version-management/mercurial/default.nix             | 9 +++++----
 pkgs/top-level/all-packages.nix                          | 9 +++++++--
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 4d8b2fe27c60..1be02ba3196f 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, python, makeWrapper, docutils, unzip, hg-git, dulwich
-, guiSupport ? false, tk ? null, curses, cacert
-
+{ stdenv, fetchurl, python, makeWrapper, docutils, unzip, curses, cacert
+, guiSupport ? false, tk ? null
+, gitSupport ? false, hg-git ? null, dulwich ? null
 , ApplicationServices }:
 
 let
@@ -41,7 +41,8 @@ stdenv.mkDerivation {
     ''
       for i in $(cd $out/bin && ls); do
         wrapProgram $out/bin/$i \
-          --prefix PYTHONPATH : "$(toPythonPath "$out ${curses}"):$(toPythonPath "$out ${hg-git}"):$(toPythonPath "$out ${dulwich}")" \
+          --prefix PYTHONPATH : "$(toPythonPath "$out ${curses}")${stdenv.lib.optionalString gitSupport
+            '':$(toPythonPath "$out ${hg-git}"):$(toPythonPath "$out ${dulwich}")'' }" \
           $WRAP_TK
       done
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e7ca4dcd6e5..ae7b6a30da7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11947,12 +11947,17 @@ let
   mendeley = callPackage ../applications/office/mendeley { };
 
   mercurial = callPackage ../applications/version-management/mercurial {
-    inherit (pythonPackages) curses docutils hg-git dulwich;
+    inherit (pythonPackages) curses docutils;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
     guiSupport = false; # use mercurialFull to get hgk GUI
+    gitSupport = false; # use mercurialFull to get hg-git
   };
 
-  mercurialFull = appendToName "full" (pkgs.mercurial.override { guiSupport = true; });
+  mercurialFull = appendToName "full" (pkgs.mercurial.override {
+    guiSupport = true;
+    gitSupport = true;
+    inherit (pythonPackages) hg-git dulwich;
+  });
 
   merkaartor = callPackage ../applications/misc/merkaartor { };
 
