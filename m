From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] linuxPackages.ply: replace p7zip with libarchive
Date: Thu, 14 May 2020 18:56:12 +0000
Message-ID: <87837.patch.8517518c694a@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/8517518c694a453c258ce0d3e2445a861b378441
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ply/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index 1d98cfb0cd18..7676370d37ef 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, kernel, fetchFromGitHub, autoreconfHook, yacc, flex, p7zip, rsync }:
+{ stdenv, kernel, fetchFromGitHub, autoreconfHook, yacc, flex, libarchive, rsync }:
 
 assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "4.0";
 
@@ -7,7 +7,7 @@ let
 in stdenv.mkDerivation {
   pname = "ply";
   inherit version;
-  nativeBuildInputs = [ autoreconfHook flex yacc p7zip rsync ];
+  nativeBuildInputs = [ autoreconfHook flex yacc rsync ];
 
   src = fetchFromGitHub {
     owner = "iovisor";
@@ -25,8 +25,8 @@ in stdenv.mkDerivation {
       chmod -R a+w linux-${kernel.version}
     else
       # ply wants to install header files to its build directory
-      # use 7z to handle multiple archive formats transparently
-      7z x ${kernel.src} -so | 7z x -aoa -si -ttar
+      # use libarchive to handle multiple archive formats transparently
+      ${libarchive}/bin/bsdtar -xf ${kernel.src}
     fi
 
     configureFlagsArray+=(--with-kerneldir=$(echo $(pwd)/linux-*))
