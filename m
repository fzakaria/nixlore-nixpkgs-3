From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] WIP: OVMF: removes confusion with target/host
Date: Sun, 30 Dec 2018 05:50:18 +0000
Message-ID: <53064.patch.ec4bbb00296e@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/ec4bbb00296e4f2c35dd88099a1bdfc2d71375b9
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index d67cbf100cad..5a81d237ae58 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, edk2, nasm, iasl, seabios, openssl, secureBoot ? false }:
+{ stdenv, lib, buildPackages, edk2, nasm, iasl, seabios, openssl, secureBoot ? false }:
 
 let
   projectDscPath = if stdenv.isi686 then
@@ -14,7 +14,8 @@ let
 
   version = (builtins.parseDrvName edk2.name).version;
 
-  inherit (edk2) src targetArch;
+  inherit (edk2) src;
+  hostArch = buildPackages.edk2.targetArch;
 
   buildFlags = if stdenv.isAarch64 then ""
     else if seabios == null then ''${lib.optionalString secureBoot "-DSECURE_BOOT_ENABLE=TRUE"}''
@@ -68,13 +69,13 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
     export EDK2_TOOLCHAIN=GCC49
 
     # Configures for cross-compiling
-    export ''${EDK2_TOOLCHAIN}_${targetArch}_PREFIX=${stdenv.targetPlatform.config}-
-    export EDK2_HOST_ARCH=${targetArch}
+    export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.targetPlatform.config}-
+    export EDK2_HOST_ARCH=${hostArch}
     '' + ''
     build \
       -n $NIX_BUILD_CORES \
       ${buildFlags} \
-      -a ${targetArch} \
+      -a ${hostArch} \
       ${lib.optionalString crossCompiling "-t $EDK2_TOOLCHAIN"}
   '';
 
