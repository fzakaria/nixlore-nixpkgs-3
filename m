From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxConfig: avoid buildPackages.callPackage
Date: Wed, 30 Oct 2019 07:16:38 +0000
Message-ID: <72287.patch.57a9ba010a9d@nixpkgs.nixlore.dev>
In-Reply-To: <72287@nixpkgs.nixlore.dev>
References: <72287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72287/commits/57a9ba010a9d00f575fb0191d836c59bc91ab67b
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ff739167fb9..588019e6a664 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16310,25 +16310,26 @@ in
   linuxManualConfig = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {});
 
   # Derive one of the default .config files
-  linuxConfig = let
-    kernelArch = stdenv.hostPlatform.kernelArch;
-  in buildPackages.callPackage ({
+  linuxConfig = {
     src,
     version ? (builtins.parseDrvName src.name).version,
     makeTarget ? "defconfig",
     name ? "kernel.config",
-    lib, stdenv, bison, flex
-  }: stdenv.mkDerivation {
+  }: stdenvNoCC.mkDerivation {
     inherit name src;
-    nativeBuildInputs = lib.optionals (lib.versionAtLeast version "4.16") [ bison flex ];
+    depsBuildBuild = [ buildPackages.stdenv.cc ]
+      ++ lib.optionals (lib.versionAtLeast version "4.16") [ buildPackages.bison buildPackages.flex ];
     buildPhase = ''
       set -x
-      make ${makeTarget} ARCH=${kernelArch}
+      make \
+        ARCH=${stdenv.hostPlatform.kernelArch} \
+        HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc \
+        ${makeTarget}
     '';
     installPhase = ''
       cp .config $out
     '';
-  });
+  };
 
   buildLinux = attrs: callPackage ../os-specific/linux/kernel/generic.nix attrs;
 
