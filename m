From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] WIP: fixes build inputs for OVMF and reduces dead code.
Date: Sun, 30 Dec 2018 05:50:23 +0000
Message-ID: <53064.patch.5cd8d8e71dc3@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/5cd8d8e71dc318c95a79cad2c34cfc3efee6ffa9
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix |  6 ++++--
 pkgs/development/compilers/edk2/default.nix       | 11 ++---------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 5f9ce3fee158..46ee7529e770 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPackages, edk2, nasm, iasl, seabios, openssl, secureBoot ? false }:
+{ stdenv, lib, buildPackages, edk2, seabios, openssl, secureBoot ? false }:
 
 let
   projectDscPath = if stdenv.isi686 then
@@ -28,7 +28,9 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
   outputs = [ "out" "fd" ];
 
   # TODO: properly include openssl for secureBoot
-  buildInputs = [nasm iasl] ++ stdenv.lib.optionals (secureBoot == true) [ openssl ];
+  buildInputs = [ ] ++ stdenv.lib.optionals (secureBoot == true) [ openssl ];
+
+  nativeBuildInputs = [ buildPackages.iasl ];
 
   hardeningDisable = [ "stackprotector" "pic" "fortify" ];
 
diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 82b9d2e9782f..c43146924d11 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPackages, targetPlatform, buildPlatform, fetchFromGitHub, fetchpatch, libuuid, python2 }:
+{ stdenv, buildPackages, targetPlatform, hostPlatform, fetchFromGitHub, fetchpatch, libuuid, python2 }:
 
 let
 # Given a platform, returns the edk2-valid arch.
@@ -72,7 +72,6 @@ edk2 = stdenv.mkDerivation {
   passthru = {
     inherit targetArch hostArch;
     setup = projectDscPath: attrs: {
-      nativeBuildInputs = [ buildPythonEnv buildPackages.iasl ] ++ attrs.nativeBuildInputs or [];
       nativeBuildInputs = [ buildPythonEnv ] ++ attrs.nativeBuildInputs or [];
 
       configurePhase = ''
@@ -81,15 +80,9 @@ edk2 = stdenv.mkDerivation {
         cp ${edk2}/BaseTools/Conf/target.template Conf/target.txt
         sed -i Conf/target.txt \
           -e 's|Nt32Pkg/Nt32Pkg.dsc|${projectDscPath}|' \
-          -e 's|MYTOOLS|GCC49|' \
-          -e 's|IA32|${targetArch}|' \
-          -e 's|DEBUG|RELEASE|'\
+          -e 's|DEBUG|RELEASE|'
 
         cp ${edk2}/BaseTools/Conf/tools_def.template Conf/tools_def.txt
-        sed -i Conf/tools_def.txt \
-          -e 's|DEFINE GCC48_IA32_PREFIX       = /usr/bin/|DEFINE GCC48_IA32_PREFIX       = ""|' \
-          -e 's|DEFINE GCC48_X64_PREFIX        = /usr/bin/|DEFINE GCC48_X64_PREFIX        = ""|' \
-          -e 's|DEFINE UNIX_IASL_BIN           = /usr/bin/iasl|DEFINE UNIX_IASL_BIN           = ${buildPackages.iasl}/bin/iasl|'
 
         export WORKSPACE="$PWD"
         export EFI_SOURCE="$PWD/EdkCompatibilityPkg"
