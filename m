From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mxu11x0: 1.3.11 -> 1.3.11+git2017-07-13
Date: Mon, 28 Aug 2017 22:48:47 +0000
Message-ID: <28662.patch.13f4ce8cc953@nixpkgs.nixlore.dev>
In-Reply-To: <28662@nixpkgs.nixlore.dev>
References: <28662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28662/commits/13f4ce8cc953951d29188c088d5e33ca2002a2d7
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mxu11x0/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/mxu11x0/default.nix b/pkgs/os-specific/linux/mxu11x0/default.nix
index 6f16debaedff..d21bed7cbe4a 100644
--- a/pkgs/os-specific/linux/mxu11x0/default.nix
+++ b/pkgs/os-specific/linux/mxu11x0/default.nix
@@ -1,16 +1,13 @@
 { stdenv, fetchFromGitHub, kernel }:
 
-# it doesn't compile anymore on 3.14
-assert stdenv.lib.versionAtLeast kernel.version "3.18";
-
 stdenv.mkDerivation {
-  name = "mxu11x0-1.3.11-${kernel.version}";
+  name = "mxu11x0-1.3.11+git2017-07-13-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "ellysh";
     repo = "mxu11x0";
-    rev = "de54053d6f297785d77aba9e9c880001519ffddf";
-    sha256 = "1zmqanw22pgaj3b3lnciq33w6svm5ngg6g0k5xxwwijixg8ri3lf";
+    rev = "cbbb5ec2045939209117cb5fcd6c7c23bcc109ef";
+    sha256 = "0wf44pnz5aclvg2k1f8ljnwws8hh6191i5h06nz95ijbxhwz63w4";
   };
 
   preBuild = ''
@@ -19,6 +16,7 @@ stdenv.mkDerivation {
     sed -i -e 's|/lib/modules|${kernel.dev}/lib/modules|' driver/mxconf
     sed -i -e 's|/lib/modules|${kernel.dev}/lib/modules|' driver/Makefile
   '';
+  
   installPhase = ''
     install -v -D -m 644 ./driver/mxu11x0.ko "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/usb/serial/mxu11x0.ko"
     install -v -D -m 644 ./driver/mxu11x0.ko "$out/lib/modules/${kernel.modDirVersion}/misc/mxu11x0.ko"
@@ -36,5 +34,6 @@ stdenv.mkDerivation {
     license = licenses.gpl1;
     maintainers = with maintainers; [ uralbash ];
     platforms = platforms.linux;
+    broken = (versionOlder kernel.version "4.9");
   };
 }
