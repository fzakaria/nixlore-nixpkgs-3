From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] musl-utils: comments, clean up a bit
Date: Thu, 19 Apr 2018 22:42:21 +0000
Message-ID: <39176.patch.7dc8ad720b73@nixpkgs.nixlore.dev>
In-Reply-To: <39176@nixpkgs.nixlore.dev>
References: <39176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39176/commits/7dc8ad720b731576173e456c5589eece76430bf5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/utils.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/musl/utils.nix b/pkgs/os-specific/linux/musl/utils.nix
index 9eff62f1f1b2..0cb47b46adef 100644
--- a/pkgs/os-specific/linux/musl/utils.nix
+++ b/pkgs/os-specific/linux/musl/utils.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libbsd }:
+{ stdenv, fetchurl, libbsd, useLibBSDOverlay ? (stdenv.hostPlatform.libc == "glibc") }:
 
 let
   rev = "89a718d88ec7466e721f3bbe9ede5ffe58061d78";
@@ -20,15 +20,17 @@ in stdenv.mkDerivation {
   unpackPhase = ":";
 
   NIX_CFLAGS_COMPILE = stdenv.lib.optionals (stdenv.hostPlatform.libc == "glibc") [
-    "-D_XOPEN_SOURCE=700"
-    "-D_DEFAULT_SOURCE"
-
+    "-D_XOPEN_SOURCE=700" # for LONG_BIT
+    "-D_DEFAULT_SOURCE"   # for h_addr compat define
+  ] ++ stdenv.lib.optionals useLibBSDOverlay [
+    # for strlcpy
+    # "overlay" forwards to normal headers and adds bsd functions
     "-I${stdenv.lib.getDev libbsd}/include/bsd"
     "-DLIBBSD_OVERLAY"
   ];
-  NIX_LDFLAGS = stdenv.lib.optional (stdenv.hostPlatform.libc == "glibc") "-lbsd";
+  NIX_LDFLAGS = stdenv.lib.optional useLibBSDOverlay "-lbsd";
 
-  buildInputs = stdenv.lib.optional (stdenv.hostPlatform.libc == "glibc") libbsd;
+  buildInputs = stdenv.lib.optional useLibBSDOverlay libbsd;
 
   buildPhase = ''
     mkdir -p bin
