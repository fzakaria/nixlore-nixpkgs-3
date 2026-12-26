From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.compiler-rt: add missing lua dependency on NetBSD
Date: Sat, 26 Dec 2026 17:32:08 +0000
Message-ID: <607708.patch.9cbd8a5fc880@nixpkgs.nixlore.dev>
In-Reply-To: <607708@nixpkgs.nixlore.dev>
References: <607708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607708/commits/9cbd8a5fc8805ed0e0a9727c88e0aac9779ff201
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NetBSD headers have a dependency on lua, including it in
`include/sys/lua.h`.

Error can be seen when building `llvmPackages.compiler-rt` as:

  include/sys/lua.h:40:10: fatal error: lua.h: No such file or directory
     40 | #include <lua.h>                /* for lua_State */
        |          ^~~~~~~

This can't be added as a dependency in `netbsd.sys-headers`, because it
would create a cycle.
---
 .../development/compilers/llvm/common/compiler-rt/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index ee2a2e8fb9ff..9921e1d3d76b 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -16,6 +16,7 @@
   bionic,
   freebsd,
   openbsd,
+  lua5_5,
 
   # Some platforms have switched to using compiler-rt, but still want a
   # libgcc.a for ABI compat purposes. The use case would be old code that
@@ -148,7 +149,8 @@ stdenv.mkDerivation (finalAttrs: {
         python3
       ]
     ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
-    ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
+    ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include
+    ++ lib.optional (stdenv.hostPlatform.isNetBSD) lua5_5;
 
   strictDeps = true;
 
