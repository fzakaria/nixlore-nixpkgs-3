From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gccWithoutTargetLibc: enable langCC on mlibc platforms
Date: Sun, 05 Jan 2025 09:47:48 +0000
Message-ID: <371092.patch.375ce6c463d8@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/375ce6c463d8b2b39da876c3a23dcf239bab7306
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously gccWithoutTargetLibc was built with `langCC = false;`, which
meant stdenvNoLibc had C++ support when not cross compiling or when the
host platform toolchain is LLVM, but did not have C++ support when cross
compiling for a non-Darwin and non-LLVM host platform. This patch
enables langCC in gccWithoutTargetLibc for mlibc platforms, because
mlibc is written in C++. Sadly enabling this for musl doesn't work so
I've left a FIXME for someone else to look into it.

Co-Authored-By: Artturin <Artturin@artturin.com>
---
 pkgs/top-level/all-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d85a9faa1bec..9cfc58cbe7a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2938,7 +2938,14 @@ with pkgs;
         isl = if !stdenv.hostPlatform.isDarwin then isl_0_20 else null;
 
         withoutTargetLibc = true;
-        langCC = stdenv.targetPlatform.isCygwin; # can't compile libcygwin1.a without C++
+        # Enable g++ for mlibc platforms, as mlibc is written in C++.
+        # FIXME: This would be enabled for all platforms but it seems to break
+        #        cross compiling for musl. It does work with mlibc.
+        #        Having no C++ support only when not using LLVM and cross
+        #        compiling is weird, especially because if either of those
+        #        are true, stdenvNoLibc will have C++ support.
+        # can't compile libcygwin1.a without C++
+        langCC = stdenv.targetPlatform.isMlibc || stdenv.targetPlatform.isCygwin;
         libcCross = libc1;
         targetPackages.stdenv.cc.bintools = binutilsNoLibc;
         enableShared =
