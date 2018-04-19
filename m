From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] musl-utils: fix build with glibc to be friendly :)
Date: Thu, 19 Apr 2018 22:42:20 +0000
Message-ID: <39176.patch.9db028dd82bc@nixpkgs.nixlore.dev>
In-Reply-To: <39176@nixpkgs.nixlore.dev>
References: <39176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39176/commits/9db028dd82bc630f84dd39cc76440e5d2f316c28
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/utils.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/musl/utils.nix b/pkgs/os-specific/linux/musl/utils.nix
index 3e8bb0b06479..9eff62f1f1b2 100644
--- a/pkgs/os-specific/linux/musl/utils.nix
+++ b/pkgs/os-specific/linux/musl/utils.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, libbsd }:
 
 let
   rev = "89a718d88ec7466e721f3bbe9ede5ffe58061d78";
@@ -19,6 +19,17 @@ in stdenv.mkDerivation {
 
   unpackPhase = ":";
 
+  NIX_CFLAGS_COMPILE = stdenv.lib.optionals (stdenv.hostPlatform.libc == "glibc") [
+    "-D_XOPEN_SOURCE=700"
+    "-D_DEFAULT_SOURCE"
+
+    "-I${stdenv.lib.getDev libbsd}/include/bsd"
+    "-DLIBBSD_OVERLAY"
+  ];
+  NIX_LDFLAGS = stdenv.lib.optional (stdenv.hostPlatform.libc == "glibc") "-lbsd";
+
+  buildInputs = stdenv.lib.optional (stdenv.hostPlatform.libc == "glibc") libbsd;
+
   buildPhase = ''
     mkdir -p bin
     for x in $srcs; do
