From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idrisPackages: Progress reporting
Date: Wed, 27 Jun 2018 11:43:55 +0000
Message-ID: <42647.patch.3323a30db918@nixpkgs.nixlore.dev>
In-Reply-To: <42647@nixpkgs.nixlore.dev>
References: <42647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42647/commits/3323a30db9181f6ad0a1f4e962cd54bca40b5529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/build-idris-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index 0416e76afa9e..b37fae808bc8 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -1,5 +1,5 @@
 # Build an idris package
-{ stdenv, idrisPackages, gmp }:
+{ stdenv, idrisPackages, gmp, expect }:
   { idrisDeps ? []
   , name
   , version
@@ -27,7 +27,7 @@ stdenv.mkDerivation ({
   '';
 
   buildPhase = ''
-    ${idris-with-packages}/bin/idris --build *.ipkg
+    unbuffer ${idris-with-packages}/bin/idris --build *.ipkg
   '';
 
   checkPhase = ''
@@ -40,7 +40,7 @@ stdenv.mkDerivation ({
     ${idris-with-packages}/bin/idris --install *.ipkg --ibcsubdir $out/libs
   '';
 
-  buildInputs = [ gmp ] ++ extraBuildInputs;
+  buildInputs = [ gmp expect ] ++ extraBuildInputs;
 
   propagatedBuildInputs = idrisDeps;
 })
