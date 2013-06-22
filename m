From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/47] Add default 'emacsPackages' attribute set, default to emacs24.
Date: Sat, 22 Jun 2013 00:04:52 +0000
Message-ID: <664.patch.fe3461baa815@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/fe3461baa815905c35f83b1d73c89c65d1df184b
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/all-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afb0e7e639a4..50a523d9a528 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7102,6 +7102,7 @@ let
   elvis = callPackage ../applications/editors/elvis { };
 
   emacs = emacs24;
+  emacsPackages = recurseIntoAttrs emacs24Packages;
 
   emacs23 = callPackage ../applications/editors/emacs-23 {
     stdenv =
@@ -7131,14 +7132,14 @@ let
     imagemagick = null;
   };
 
-  emacsPackages = emacs: self: import ./emacs-packages.nix {
+  makeEmacsPackages = emacs: self: import ./emacs-packages.nix {
     inherit pkgs;
     inherit emacs;
     callPackage = newScope self;
   };
 
-  emacs23Packages = (emacsPackages emacs23 pkgs.emacs23Packages);
-  emacs24Packages = (emacsPackages emacs24 pkgs.emacs24Packages);
+  emacs23Packages = (makeEmacsPackages emacs23 pkgs.emacs23Packages);
+  emacs24Packages = (makeEmacsPackages emacs24 pkgs.emacs24Packages);
 
   epdfview = callPackage ../applications/misc/epdfview { };
 
