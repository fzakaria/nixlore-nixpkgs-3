From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_5.compiler-rt: Backport llvm 6.x's ustat fix after glibc 2.28 deprecated <sys/ustat.h>
Date: Mon, 17 Feb 2020 23:11:24 +0000
Message-ID: <80381.patch.1c7fb9a4c1e1@nixpkgs.nixlore.dev>
In-Reply-To: <80381@nixpkgs.nixlore.dev>
References: <80381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80381/commits/1c7fb9a4c1e1cbe5aded3d90e8ceb05a346f6e85
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/5/compiler-rt.nix          |  5 ++-
 pkgs/development/compilers/llvm/5/ustat.patch | 40 +++++++++++++++++++
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/llvm/5/ustat.patch

diff --git a/pkgs/development/compilers/llvm/5/compiler-rt.nix b/pkgs/development/compilers/llvm/5/compiler-rt.nix
index 0282591b6e20..e9c282c0dc09 100644
--- a/pkgs/development/compilers/llvm/5/compiler-rt.nix
+++ b/pkgs/development/compilers/llvm/5/compiler-rt.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation {
 
   patches = [
     ./compiler-rt-codesign.patch # Revert compiler-rt commit that makes codesign mandatory
-  ] ++ optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch;
+  ] ++ (if stdenv.hostPlatform.isMusl then
+    [ ./sanitizers-nongnu.patch ]
+  else
+    [ ./ustat.patch ]);
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
   # to get it, but they're unfree. Since LLVM is rather central to the stdenv, we patch out TSAN support so that Hydra
diff --git a/pkgs/development/compilers/llvm/5/ustat.patch b/pkgs/development/compilers/llvm/5/ustat.patch
new file mode 100644
index 000000000000..1c533a3d244e
--- /dev/null
+++ b/pkgs/development/compilers/llvm/5/ustat.patch
@@ -0,0 +1,40 @@
+# <sys/ustat.h> wa removed from glibc 2.28 in commit cf2478d53ad7071e84c724a986b56fe17f4f4ca7
+# LLVM backported the fix for this to their 6.x branch, but not to their 5.x branch.
+# https://bugs.llvm.org/show_bug.cgi?id=37418
+# https://reviews.llvm.org/D47165
+# https://reviews.llvm.org/D47281
+# https://reviews.llvm.org/file/data/lwk7tvnagvylkwkgymvq/PHID-FILE-jvepapocdgor5vr2mphf/D47281.diff
+
+Index: lib/sanitizer_common/sanitizer_platform_limits_posix.cc
+===================================================================
+--- a/lib/sanitizer_common/sanitizer_platform_limits_posix.cc
++++ b/lib/sanitizer_common/sanitizer_platform_limits_posix.cc
+@@ -159,7 +159,6 @@
+ # include <sys/procfs.h>
+ #endif
+ #include <sys/user.h>
+-#include <sys/ustat.h>
+ #include <linux/cyclades.h>
+ #include <linux/if_eql.h>
+ #include <linux/if_plip.h>
+@@ -253,7 +252,19 @@
+ #endif // SANITIZER_LINUX || SANITIZER_FREEBSD
+ 
+ #if SANITIZER_LINUX && !SANITIZER_ANDROID
+-  unsigned struct_ustat_sz = sizeof(struct ustat);
++  // Use pre-computed size of struct ustat to avoid <sys/ustat.h> which
++  // has been removed from glibc 2.28.
++#if defined(__aarch64__) || defined(__s390x__) || defined (__mips64) \
++  || defined(__powerpc64__) || defined(__arch64__) || defined(__sparcv9) \
++  || defined(__x86_64__)
++#define SIZEOF_STRUCT_USTAT 32
++#elif defined(__arm__) || defined(__i386__) || defined(__mips__) \
++  || defined(__powerpc__) || defined(__s390__)
++#define SIZEOF_STRUCT_USTAT 20
++#else
++#error Unknown size of struct ustat
++#endif
++  unsigned struct_ustat_sz = SIZEOF_STRUCT_USTAT;
+   unsigned struct_rlimit64_sz = sizeof(struct rlimit64);
+   unsigned struct_statvfs64_sz = sizeof(struct statvfs64);
+ #endif // SANITIZER_LINUX && !SANITIZER_ANDROID
