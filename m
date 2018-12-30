From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] WIP: OVMF: removes cross-compiling conditional.
Date: Sun, 30 Dec 2018 05:50:19 +0000
Message-ID: <53064.patch.4c57799295cb@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/4c57799295cb897d3221f5faf54d44028d52ef2a
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 5a81d237ae58..0f956694b9ef 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -10,8 +10,6 @@ let
   else
     throw "Unsupported architecture";
 
-  crossCompiling = stdenv.buildPlatform != stdenv.hostPlatform;
-
   version = (builtins.parseDrvName edk2.name).version;
 
   inherit (edk2) src;
@@ -64,19 +62,19 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
     ''}
   '';
 
-  buildPhase = lib.optionalString crossCompiling ''
+  buildPhase = ''
     # This is required, even though it is set in target.txt in edk2/default.nix.
     export EDK2_TOOLCHAIN=GCC49
 
     # Configures for cross-compiling
     export ''${EDK2_TOOLCHAIN}_${hostArch}_PREFIX=${stdenv.targetPlatform.config}-
     export EDK2_HOST_ARCH=${hostArch}
-    '' + ''
+
     build \
       -n $NIX_BUILD_CORES \
       ${buildFlags} \
       -a ${hostArch} \
-      ${lib.optionalString crossCompiling "-t $EDK2_TOOLCHAIN"}
+      -t $EDK2_TOOLCHAIN
   '';
 
   postFixup = if stdenv.isAarch64 || stdenv.isAarch32 then ''
