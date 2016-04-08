From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_grsec.kernelHeaders: fix gcc5 build
Date: Fri, 08 Apr 2016 07:38:56 +0000
Message-ID: <14530.patch.d4fb9b14c366@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530/commits/d4fb9b14c36625e7457a518bf8fc524c278adaf2
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds gmp, libmpc, mpfr, and bc for gcc plugin support.  Running 'make
prepare' before building turns out to be necessary.
---
 pkgs/os-specific/linux/kernel-headers/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index a33d24fc847b..65794dcebd7e 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, kernel, perl }:
+{ stdenv, kernel, perl, gmp, libmpc, mpfr, bc }:
 
 let
   baseBuildFlags = [ "INSTALL_HDR_PATH=$(out)" "headers_install" ];
@@ -7,7 +7,13 @@ in stdenv.mkDerivation {
 
   inherit (kernel) src patches;
 
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [ perl ]
+    ++ stdenv.lib.optionals (kernel.features.grsecurity or false) [ gmp libmpc mpfr bc ];
+
+  preConfigure = stdenv.lib.optionals (kernel.features.grsecurity or false) ''
+    cp ${kernel.configfile} .config
+    make prepare
+  '';
 
   buildFlags = [ "ARCH=${stdenv.platform.kernelArch}" ] ++ baseBuildFlags;
 
