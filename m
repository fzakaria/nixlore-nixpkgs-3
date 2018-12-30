From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] WIP: removes useless buildInputs.
Date: Sun, 30 Dec 2018 05:50:21 +0000
Message-ID: <53064.patch.1aa499ae6668@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/1aa499ae6668a174306b607c1b9aed20e04ee789
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 656efe649f0e..7623e368e3a0 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -72,8 +72,8 @@ edk2 = stdenv.mkDerivation {
   passthru = {
     inherit targetArch hostArch;
     setup = projectDscPath: attrs: {
-      buildInputs = [] ++ attrs.buildInputs or [];
       nativeBuildInputs = [ buildPythonEnv buildPackages.iasl ] ++ attrs.nativeBuildInputs or [];
+      nativeBuildInputs = [ buildPythonEnv ] ++ attrs.nativeBuildInputs or [];
 
       configurePhase = ''
         mkdir -v Conf
@@ -105,7 +105,7 @@ edk2 = stdenv.mkDerivation {
       ";
 
       installPhase = "mv -v Build/*/* $out";
-    } // (removeAttrs attrs [ "buildInputs" "nativeBuildInputs" ] );
+    } // (removeAttrs attrs [ "nativeBuildInputs" ] );
   };
 };
 
