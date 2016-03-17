From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/44] Move pkgsOrig outside applyGlobalOverrides and provide it as argument.
Date: Thu, 17 Mar 2016 21:35:34 +0000
Message-ID: <14000.patch.f9a29887fe5e@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/f9a29887fe5e8c6205a982ef3fed4b77553c43b9
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a80c5b48d22..1f8b04a83504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -90,15 +90,18 @@ let
   # (un-overriden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  pkgs = applyGlobalOverrides (config.packageOverrides or (pkgs: {}));
+  pkgs = applyGlobalOverrides pkgsInit (config.packageOverrides or (pkgs: {}));
 
   mkOverrides = pkgsOrig: overrides: overrides //
         (lib.optionalAttrs (pkgsOrig.stdenv ? overrides && crossSystem == null) (pkgsOrig.stdenv.overrides pkgsOrig));
 
+  # The un-overriden packages, passed to `overrider'.
+  pkgsInit = pkgsFun pkgs {};
+
   # Return the complete set of packages, after applying the overrides
   # returned by the `overrider' function (see above).  Warning: this
   # function is very expensive!
-  applyGlobalOverrides = overrider:
+  applyGlobalOverrides = pkgsOrig: overrider:
     let
       # Call the overrider function.  We don't want stdenv overrides
       # in the case of cross-building, or otherwise the basic
@@ -106,9 +109,6 @@ let
       # adapter.
       overrides = mkOverrides pkgsOrig (overrider pkgsOrig);
 
-      # The un-overriden packages, passed to `overrider'.
-      pkgsOrig = pkgsFun pkgs {};
-
       # The overriden, final packages.
       pkgs = pkgsFun pkgs overrides;
     in pkgs;
