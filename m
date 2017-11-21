From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernel: enableParallelBuilding now works
Date: Tue, 21 Nov 2017 06:49:29 +0000
Message-ID: <31887.patch.825610718697@nixpkgs.nixlore.dev>
In-Reply-To: <31887@nixpkgs.nixlore.dev>
References: <31887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31887/commits/825610718697f5ecbc16973d12803ecb9cc824c0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 28ad5aeca35f..dffc9b45dee9 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -219,10 +219,11 @@ let
     };
 in
 
-stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKernelPatches) configfile) // {
+stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKernelPatches) configfile) // rec {
   name = "linux-${version}";
 
   enableParallelBuilding = true;
+  NIX_BUILD_CORES=if enableParallelBuilding then 0 else 1;
 
   nativeBuildInputs = [ perl bc nettools openssl gmp libmpc mpfr ]
     ++ optional (stdenv.platform.kernelTarget == "uImage") ubootTools;
