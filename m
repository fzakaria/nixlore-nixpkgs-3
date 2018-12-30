From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] WIP: resolves nativeBuildInputs issues.
Date: Sun, 30 Dec 2018 05:50:24 +0000
Message-ID: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/e70532c32801d6e399abf8fd6fe80e9afc81df77
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix | 4 ++--
 pkgs/development/compilers/edk2/default.nix       | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 46ee7529e770..61ff45f8aa83 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPackages, edk2, seabios, openssl, secureBoot ? false }:
+{ stdenv, lib, buildPackages, edk2, seabios, openssl, iasl, nasm, secureBoot ? false }:
 
 let
   projectDscPath = if stdenv.isi686 then
@@ -30,7 +30,7 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
   # TODO: properly include openssl for secureBoot
   buildInputs = [ ] ++ stdenv.lib.optionals (secureBoot == true) [ openssl ];
 
-  nativeBuildInputs = [ buildPackages.iasl ];
+  nativeBuildInputs = [ iasl nasm ];
 
   hardeningDisable = [ "stackprotector" "pic" "fortify" ];
 
diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index c43146924d11..de7829ec90e7 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -39,9 +39,9 @@ edk2 = stdenv.mkDerivation {
     })
   ];
 
-  buildInputs = [ libuuid ];
+  nativeBuildInputs = [ libuuid buildPythonEnv ];
 
-  depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.libuuid buildPythonEnv ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   makeFlags = [
     "-C" "BaseTools"
