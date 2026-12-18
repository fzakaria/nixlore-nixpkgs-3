From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.akvcam: install module through modules_install
Date: Fri, 18 Dec 2026 16:50:22 +0000
Message-ID: <604303.patch.79a7767d61f2@nixpkgs.nixlore.dev>
In-Reply-To: <604303@nixpkgs.nixlore.dev>
References: <604303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604303/commits/79a7767d61f26c2aec23324ce562a17f6824fc6b
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/akvcam/default.nix | 31 ++++++++++++++++-------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/akvcam/default.nix b/pkgs/os-specific/linux/akvcam/default.nix
index 61b2649cd718..d034b94ca997 100644
--- a/pkgs/os-specific/linux/akvcam/default.nix
+++ b/pkgs/os-specific/linux/akvcam/default.nix
@@ -6,28 +6,41 @@
   kernelModuleMakeFlags,
 }:
 
-stdenv.mkDerivation rec {
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "akvcam";
   version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "webcamoid";
     repo = "akvcam";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-HTST8M2o60mY8Yr4YewQ3wPYD+AWJYivyZFT7mUFpsw=";
   };
-  sourceRoot = "${src.name}/src";
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  enableParallelBuilding = true;
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
+
   makeFlags = kernelModuleMakeFlags ++ [
-    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KERNEL_DIR=${KDIR}/build"
+    "KVER=${kernel.modDirVersion}"
+    "KDIR=${KDIR}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=updates"
   ];
 
-  installPhase = ''
-    install -m644 -b -D akvcam.ko $out/lib/modules/${kernel.modDirVersion}/akvcam.ko
-  '';
+  installTargets = [ "modules_install" ];
 
-  enableParallelBuilding = true;
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
 
   meta = {
     description = "Virtual camera driver for Linux";
@@ -36,4 +49,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
   };
-}
+})
