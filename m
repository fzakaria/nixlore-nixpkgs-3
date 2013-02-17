From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] Less intrussive fix for glibc 2.16 cross-rpcgen build
Date: Sun, 17 Feb 2013 22:58:07 +0000
Message-ID: <321.patch.636722eb9369@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/636722eb93699d17c032c8734a2e1eda6453a4ff
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using LD_LIBRARY_PATH, sets overrides of libs for all binaries run.

On mips64, the libz in the bootstrap-tools is a bit incompatible with
the libz binutils are built with (ld.so outputs a warning at every program run
that uses libz). binutils need to be dynamically linked to the libz they
have been linked to.

Glibc creates 'shlib.lds' using the gas program output, and it includes the
ld.so warning in case of using LD_LIBRARY_PATH. That breaks the glibc build.

As Makefile includes BUILD_LDFLAGS for the purpose of cross-rpcgen, I
use this instead of the intrusive LD_LIBRARY_PATH.
---
 pkgs/development/libraries/glibc/2.16/common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.16/common.nix b/pkgs/development/libraries/glibc/2.16/common.nix
index 84bbefee840e..ea54b45a50de 100644
--- a/pkgs/development/libraries/glibc/2.16/common.nix
+++ b/pkgs/development/libraries/glibc/2.16/common.nix
@@ -170,8 +170,7 @@ stdenv.mkDerivation ({
 
     configureScript="`pwd`/../$sourceRoot/configure"
 
-    # Needed to build rpcgen.
-    export LD_LIBRARY_PATH=${stdenv.gcc.libc}/lib
+    makeFlags="$makeFlags BUILD_LDFLAGS=-Wl,-rpath,${stdenv.gcc.libc}/lib"
 
     ${preConfigure}
   '';
