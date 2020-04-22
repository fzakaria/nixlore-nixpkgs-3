From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Wed, 22 Apr 2020 16:29:50 +0000
Message-ID: <85790.patch.d26c1f3509d6@nixpkgs.nixlore.dev>
In-Reply-To: <85790@nixpkgs.nixlore.dev>
References: <85790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790/commits/d26c1f3509d66fb22e283a71b8c89fb0f1d828b1
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/memtest86+/default.nix | 29 ++++++++++++--------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/memtest86+/default.nix b/pkgs/tools/misc/memtest86+/default.nix
index 0db6f9f72872..fa5c3b4f3a18 100644
--- a/pkgs/tools/misc/memtest86+/default.nix
+++ b/pkgs/tools/misc/memtest86+/default.nix
@@ -1,31 +1,28 @@
-{ lib, stdenv, fetchgit }:
+{ lib, stdenv, fetchurl }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "memtest86+";
-  version = "5.01-coreboot-002";
+  version = "5.31b";
 
-  src = fetchgit {
-    url = "https://review.coreboot.org/memtest86plus.git";
-    rev = "v002";
-    sha256 = "0cwx20yja24bfknqh1rjb5rl2c0kwnppzsisg1dibbak0l8mxchk";
+  src = fetchurl {
+    url = "https://www.memtest.org/download/${version}/memtest86+-${version}.tar.gz";
+    sha256 = "028zrch87ggajlb5xx1c2ab85ggl9qldpibf45735sy0haqzyiki";
   };
 
-  NIX_CFLAGS_COMPILE = "-I. -std=gnu90";
-
   hardeningDisable = [ "all" ];
 
-  buildFlags = [ "memtest.bin" ];
-
-  doCheck = false; # fails
+  doCheck = stdenv.isi686;
+  checkTarget = "run_self_test";
 
   installPhase = ''
     install -Dm0444 -t $out/ memtest.bin
   '';
 
-  meta = {
-    homepage = "http://www.memtest.org/";
-    description = "A tool to detect memory errors";
-    license = lib.licenses.gpl2;
+  meta = with lib; {
+    homepage = "https://www.memtest.org/";
+    description = "An advanced memory diagnostic tool";
+    license = licenses.gpl2Only;
     platforms = [ "x86_64-linux" "i686-linux" ];
+    maintainers = with maintainers; [ evils ];
   };
 }
