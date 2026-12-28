From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] edk2.mkDerivation: fix structured buildFlags
Date: Mon, 28 Dec 2026 03:14:55 +0000
Message-ID: <608323.patch.650b5dc17745@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/650b5dc177455f0f55ad920a5fd7e6f8a7b076d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031455.fZUqx_5m2_2afd3AQ_YNkpCN0kwl428SXyg6RlhVLu8@z>

---
 pkgs/by-name/ed/edk2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 56e9cc5809f9..be972b7d5efe 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -222,7 +222,7 @@ stdenv.mkDerivation (finalAttrs: {
 
           buildPhase = ''
             runHook preBuild
-            build -a ${targetArch} -b ${attrs.buildConfig or "RELEASE"} -t ${buildType} -p ${projectDscPath} -n $NIX_BUILD_CORES $buildFlags
+            build -a ${targetArch} -b ${attrs.buildConfig or "RELEASE"} -t ${buildType} -p ${projectDscPath} -n $NIX_BUILD_CORES "''${buildFlags[@]}"
             runHook postBuild
           '';
 
