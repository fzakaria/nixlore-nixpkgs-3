From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] WIP: edk2: fixes native inputs
Date: Sun, 30 Dec 2018 05:50:16 +0000
Message-ID: <53064.patch.b7f175451581@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/b7f1754515818b62008bb96a1eb9c4ed056b4967
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index e09d2541aa73..23b023be8c77 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -72,11 +72,8 @@ edk2 = stdenv.mkDerivation {
   passthru = {
     inherit targetArch hostArch;
     setup = projectDscPath: attrs: {
-      buildInputs = stdenv.lib.optionals (attrs ? buildInputs) attrs.buildInputs;
-      nativeBuildInputs = [ buildPythonEnv ] ++
-        stdenv.lib.optionals (attrs ? nativeBuildInputs) attrs.nativeBuildInputs;
-
-      depsBuildBuild = [ buildPackages.iasl ];
+      buildInputs = [] ++ attrs.buildInputs or [];
+      nativeBuildInputs = [ buildPythonEnv buildPackages.iasl ] ++ attrs.nativeBuildInputs or [];
 
       configurePhase = ''
         mkdir -v Conf
@@ -108,7 +105,7 @@ edk2 = stdenv.mkDerivation {
       ";
 
       installPhase = "mv -v Build/*/* $out";
-    } // (removeAttrs attrs [ "buildInputs" ] );
+    } // (removeAttrs attrs [ "buildInputs" "nativeBuildInputs" ] );
   };
 };
 
