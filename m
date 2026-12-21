From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.compiler-rt: fix static C++ builds on FreeBSD
Date: Mon, 21 Dec 2026 23:28:55 +0000
Message-ID: <605761.patch.76c48b986185@nixpkgs.nixlore.dev>
In-Reply-To: <605761@nixpkgs.nixlore.dev>
References: <605761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605761/commits/76c48b986185965c6720015e980b6025b5275b96
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../compilers/llvm/common/compiler-rt/default.nix         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index f9cbc0097e19..66d987da8c5f 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -144,8 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
       [
         python3
       ]
-    ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
-    ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
+    ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders;
 
   strictDeps = true;
 
@@ -162,8 +161,11 @@ stdenv.mkDerivation (finalAttrs: {
         # wrong, or perhaps there is a way to provide an assert.h.
         "-Wno-error=implicit-function-declaration"
       ]
+      # Bootstrap headers must not propagate into libc++ consumers through pkgsStatic.
+      ++ lib.optionals (!haveLibc && stdenv.hostPlatform.isFreeBSD) [
+        "-idirafter ${lib.getDev freebsd.include}/include"
+      ]
       ++ lib.optionals (!haveLibc && stdenv.hostPlatform.isOpenBSD) [
-        # Bootstrap headers must not propagate into libc++ consumers through pkgsStatic.
         "-idirafter ${lib.getDev openbsd.include}/include"
       ]
     );
