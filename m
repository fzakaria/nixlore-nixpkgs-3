From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.tbs: install modules through modules_install
Date: Wed, 23 Dec 2026 15:49:57 +0000
Message-ID: <606525.patch.ed23f4133350@nixpkgs.nixlore.dev>
In-Reply-To: <606525@nixpkgs.nixlore.dev>
References: <606525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606525/commits/ed23f4133350efc89fa2ea20526ea50a3862376b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
(cherry picked from commit f83b840a733da9167fde1bb6b2bbb95735bf9caa)
---
 pkgs/os-specific/linux/tbs/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
index 050f0a8c0d8d..28e729a6b539 100644
--- a/pkgs/os-specific/linux/tbs/default.nix
+++ b/pkgs/os-specific/linux/tbs/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
   kmod,
   patchutils,
   perlPackages,
@@ -60,7 +61,15 @@ stdenv.mkDerivation {
   '';
 
   buildFlags = [ "VER=${kernel.modDirVersion}" ];
-  installFlags = [ "DESTDIR=$(out)" ];
+
+  # The media_build install target copies the modules without signing them.
+  installTargets = [ "modules_install" ];
+  installFlags = kernelModuleMakeFlags ++ [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)/v4l"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ];
 
   hardeningDisable = [ "pic" ];
 
@@ -71,10 +80,6 @@ stdenv.mkDerivation {
   ]
   ++ kernel.moduleBuildDependencies;
 
-  postInstall = ''
-    find $out/lib/modules/${kernel.modDirVersion} -name "*.ko" -exec xz {} \;
-  '';
-
   meta = {
     homepage = "https://www.tbsdtv.com/";
     description = "Linux driver for TBSDTV cards";
