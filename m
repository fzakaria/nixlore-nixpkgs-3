From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idrisPackages: Fix darwin gcc calls
Date: Sun, 09 Sep 2018 02:55:16 +0000
Message-ID: <46410.patch.b99001b98ead@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410/commits/b99001b98ead0a7a70ea7fc8aff64790d64ad85a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idris packages often use gcc in their makefiles, the standard clang on
darwin seems to throw a lot of unused argument warnings, so we'll just
use the gccStdenv by default
---
 pkgs/development/idris-modules/build-idris-package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index 3ed1404fef7c..87af656d9f54 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -1,5 +1,5 @@
 # Build an idris package
-{ stdenv, lib, idrisPackages, gmp }:
+{ gccStdenv, lib, idrisPackages, gmp }:
   { idrisDeps ? []
   , noPrelude ? false
   , noBase ? false
@@ -19,7 +19,8 @@ let
     };
   };
 in
-stdenv.mkDerivation ({
+# We use gcc stdenv to get gcc calls on Darwin to work
+gccStdenv.mkDerivation ({
   name = "idris-${name}-${version}";
 
   buildInputs = [ idris-with-packages gmp ] ++ extraBuildInputs;
