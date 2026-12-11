From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.tbs: install modules through modules_install
Date: Fri, 11 Dec 2026 17:35:41 +0000
Message-ID: <600927.patch.f83b840a733d@nixpkgs.nixlore.dev>
In-Reply-To: <600927@nixpkgs.nixlore.dev>
References: <600927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600927/commits/f83b840a733da9167fde1bb6b2bbb95735bf9caa
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211173541.U5VBnRr8bJTbdmJU4J1FSYtZ-wsE2AbBp_5giE7tzek@z>

Assisted-by: Claude Code (Claude Opus 5.6)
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
