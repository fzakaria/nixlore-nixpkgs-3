From: =?utf-8?q?Cyryl_P=C5=82otnicki?= <cyplo@cyplo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disk_indicator: 2014-05-19 -> 2018-12-18
Date: Sun, 21 Jul 2019 16:29:32 +0000
Message-ID: <65230.patch.fcec18c242f4@nixpkgs.nixlore.dev>
In-Reply-To: <65230@nixpkgs.nixlore.dev>
References: <65230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65230/commits/fcec18c242f4f10cf2dc6589bef46bfe71836a71
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/disk-indicator/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/disk-indicator/default.nix b/pkgs/os-specific/linux/disk-indicator/default.nix
index 46ebc923e3b2..9da09fdfdf88 100644
--- a/pkgs/os-specific/linux/disk-indicator/default.nix
+++ b/pkgs/os-specific/linux/disk-indicator/default.nix
@@ -1,22 +1,24 @@
 { stdenv, fetchgit, libX11 }:
 
 stdenv.mkDerivation {
-  name = "disk-indicator-2014-05-19";
+  name = "disk-indicator-2018-12-18";
 
   src = fetchgit {
     url = git://github.com/MeanEYE/Disk-Indicator.git;
-    rev = "51ef4afd8141b8d0659cbc7dc62189c56ae9c2da";
-    sha256 = "10jx6mx9qarn21p2l2jayxkn1gmqhvck1wymgsr4jmbwxl8ra5kd";
+    rev = "ec2d2f6833f038f07a72d15e2d52625c23e10b12";
+    sha256 = "08q9cnjgxscx5rcn1nxdzsb81mam2yh8aqff4sr5a7vs24is06ki";
   };
 
   buildInputs = [ libX11 ];
 
   patchPhase = ''
-    substituteInPlace ./makefile --replace "COMPILER=c99" "COMPILER=gcc -std=c99"
-    substituteInPlace ./makefile --replace "COMPILE_FLAGS=" "COMPILE_FLAGS=-O2 "
+    substituteInPlace ./Makefile --replace "COMPILER=c99" "COMPILER=gcc -std=c99"
+    substituteInPlace ./Makefile --replace "COMPILE_FLAGS=" "COMPILE_FLAGS=-O2 "
+    patchShebangs ./configure.sh
   '';
 
-  buildPhase = "make -f makefile";
+  configurePhase = "./configure.sh --all";
+  buildPhase = "make -f Makefile";
 
   NIX_CFLAGS_COMPILE = "-Wno-error=cpp";
 
