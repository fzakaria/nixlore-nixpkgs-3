From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] Under pkgsFun, expand self attribute, and rename self_ to self.
Date: Thu, 17 Mar 2016 21:35:43 +0000
Message-ID: <14000.patch.8d355b8d85b7@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/8d355b8d85b7ce454bca1473bf8cc5aebf8f0c48
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, the aliases are now computed against the set of packages defined in
the set of all packages, and no longer apply to any overriden package.

I think this is better as this reduces the amount of surprizes.
---
 pkgs/top-level/all-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d21f1fd9e56..fb39447c9995 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -121,7 +121,6 @@ let
   pkgsFun = pkgs: overrides:
     let
       defaultScope = pkgs // pkgs.xorg;
-      self = helperFunctions // self_ // overrides;
 
       # Helper functions that are exported through `pkgs'.
       helperFunctions =
@@ -131,7 +130,7 @@ let
       stdenvAdapters =
         import ../stdenv/adapters.nix pkgs;
 
-      self_ = with self; {
+      self = with helperFunctions; with self; with overrides; {
 
   # Make some arguments passed to all-packages.nix available
   inherit system platform;
@@ -16468,7 +16467,7 @@ let
 
   mg = callPackage ../applications/editors/mg { };
 
-}; # self_ =
+}; # self =
 
 
 aliases = import ./aliases.nix self;
@@ -16479,7 +16478,7 @@ tweakAlias = _n: alias: with lib;
   else alias;
 
 in
-  lib.mapAttrs tweakAlias aliases // self;
+  lib.mapAttrs tweakAlias aliases // helperFunctions // self // overrides;
 
 in
   pkgs
