From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] emacs-packages: mark builtins
Date: Fri, 17 Apr 2015 17:39:09 +0000
Message-ID: <7431.patch.1b4f5976ff52@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/1b4f5976ff523ffe5c290d3f1cb15c174e686d25
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 1167f7f82b28..faa5dd5d1493 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -43,6 +43,8 @@ let
     inherit emacs stdenv texinfo;
   };
 
+  builtin = "";
+
   package = pname: pkg:
     let
       drv = { mkDerivation, fetchurl, stdenv, emacs-packages }:
@@ -115,6 +117,8 @@ let
 
       cedet = callPackage ../applications/editors/emacs-modes/cedet { };
 
+      cl = builtin;
+
       coffee = callPackage ../applications/editors/emacs-modes/coffee { };
 
       cryptol = callPackage ../applications/editors/emacs-modes/cryptol { };
@@ -125,6 +129,8 @@ let
 
       darcsum = callPackage ../applications/editors/emacs-modes/darcsum { };
 
+      ede = builtin;
+
       emacs-clang-complete-async = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
 
       emacs-session-management = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
@@ -148,6 +154,8 @@ let
               };
         in callPackage drv {};
 
+      erc = builtin;
+
       ghc-mod =
         let drv = { mkDerivation, ghc-mod, stdenv }:
               mkDerivation rec {
@@ -180,6 +188,8 @@ let
               };
         in callPackage drv {};
 
+      gnus = builtin;
+
       goto-chg =
         let drv = { mkDerivation, fetchurl, stdenv }:
               mkDerivation {
@@ -240,6 +250,8 @@ let
 
       icicles = callPackage ../applications/editors/emacs-modes/icicles { };
 
+      ido = builtin;
+
       jade =
         let drv = { mkDerivation, fetchFromGitHub, emacs-packages, stdenv }:
               mkDerivation {
@@ -274,6 +286,8 @@ let
 
       org = pkgs.hiPrio super.org;
 
+      project-mode = self.project;
+
       prolog-mode = callPackage ../applications/editors/emacs-modes/prolog { };
 
       proofgeneral_4_2 = callPackage ../applications/editors/emacs-modes/proofgeneral/4.2.nix {
@@ -315,6 +329,10 @@ let
               };
         in callPackage drv {};
 
+      semantic = builtin;
+
+      sql = builtin;
+
       stratego = callPackage ../applications/editors/emacs-modes/stratego { };
 
       structured-haskell-mode =
@@ -357,6 +375,8 @@ let
                 };
               };
         in callPackage drv {};
+
+      timeclock = builtin;
   };
 
 in self
