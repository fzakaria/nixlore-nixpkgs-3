From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/44] Move the merge of the overrides from pkgsFun to applyGlobalOverrides.
Date: Thu, 17 Mar 2016 21:35:52 +0000
Message-ID: <14000.patch.007500f2ece2@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/007500f2ece22ab43b6c73e33cb39c4c29221745
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0bb6a7ee7b8..5f94da4b6e40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -109,7 +109,7 @@ let
       (pkgs.stdenv.overrides pkgs);
 
   # The un-overriden packages, passed to `overrider'.
-  pkgsInit = pkgsFun pkgs {};
+  pkgsInit = pkgsFun pkgs;
 
   # Return the complete set of packages, after applying the overrides
   # returned by the `overrider' function (see above).  Warning: this
@@ -119,11 +119,11 @@ let
       overrides = overrider pkgs pkgsOrig // stdenvOverrides pkgsOrig;
 
       # The overriden, final packages.
-      pkgs = pkgsFun pkgs overrides;
+      pkgs = pkgsFun pkgs // overrides;
     in pkgs;
 
   # The package compositions.  Yes, this isn't properly indented.
-  pkgsFun = pkgs: overrides:
+  pkgsFun = pkgs:
     let
       defaultScope = pkgs // pkgs.xorg;
 
@@ -16449,7 +16449,7 @@ let
 aliases = import ./aliases.nix self;
 
 in
-  helperFunctions // stdenvDefault // self // aliases // overrides;
+  helperFunctions // stdenvDefault // self // aliases;
 
 in
   pkgs
