From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] elpaPackages: don't import all of pkgs
Date: Tue, 15 Dec 2015 18:41:42 +0000
Message-ID: <11750.patch.a4f4d1717d37@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/a4f4d1717d377d8d3698ed0e306e18c8278bd2a7
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/elpa-packages.nix | 8 +++-----
 pkgs/top-level/all-packages.nix                         | 5 +++--
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-packages.nix b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
index 0f92ded4043e..7b8d429f76ae 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
@@ -1,8 +1,8 @@
-pkgs: with pkgs;
+{ fetchurl, lib, stdenv, texinfo }:
 
 let
 
-  inherit (stdenv.lib) makeScope mapAttrs;
+  inherit (lib) makeScope mapAttrs;
 
   json = builtins.readFile ./elpa-packages.json;
   manifest = builtins.fromJSON json;
@@ -40,12 +40,10 @@ self:
     super = mapAttrs (mkPackage self) manifest;
 
     elpaBuild = import ../../../build-support/emacs/melpa.nix {
-      inherit (pkgs) lib stdenv fetchurl texinfo;
+      inherit fetchurl lib stdenv texinfo;
       inherit (self) emacs;
     };
 
-    builtin = null;
-
     markBroken = pkg: pkg.override {
       elpaBuild = args: self.elpaBuild (args // {
         meta = (args.meta or {}) // { broken = true; };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d12a05f83bc3..feb55346c0f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11648,8 +11648,9 @@ let
 
   emacs24PackagesNg = recurseIntoAttrs (emacsPackagesNgGen emacs24);
 
-  elpaPackages =
-    import ../applications/editors/emacs-modes/elpa-packages.nix pkgs;
+  elpaPackages = import ../applications/editors/emacs-modes/elpa-packages.nix {
+    inherit fetchurl lib stdenv texinfo;
+  };
 
   melpaStablePackages =
     import ../applications/editors/emacs-modes/melpa-stable-packages.nix pkgs;
