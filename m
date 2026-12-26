From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbsd.sys-headers: fix conflicting declaration of max_align_t in stddef.h
Date: Sat, 26 Dec 2026 17:32:09 +0000
Message-ID: <607708.patch.a534c2dccc83@nixpkgs.nixlore.dev>
In-Reply-To: <607708@nixpkgs.nixlore.dev>
References: <607708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607708/commits/a534c2dccc83f3e2d48cdea5fe09ba8225c617a1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be observed when building `llvmPackages.compiler-rt`.

There is already an upstream bug report, but no discussion round it,
yet: https://mail-index.netbsd.org/netbsd-bugs/2026/08/18/msg094514.html

The approach taken here is the same that is taken in FreeBSD, see:
https://github.com/freebsd/freebsd-src/blob/fc71b89d21ee2ef577faf1854315ed46e490c81a/include/stddef.h#L64-L70
---
 pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix    |  2 ++
 .../bsd/netbsd/pkgs/sys/max_align_t.patch        | 16 ++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/sys/max_align_t.patch

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
index 1756c21b422b..201ad9e37ea0 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
@@ -24,6 +24,8 @@
   '';
 
   patches = [
+    # https://mail-index.netbsd.org/netbsd-bugs/2026/08/18/msg094514.html
+    ./max_align_t.patch
     # multiple header dirs, see above
     ./sys-headers-incsdir.patch
   ];
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/sys/max_align_t.patch b/pkgs/os-specific/bsd/netbsd/pkgs/sys/max_align_t.patch
new file mode 100644
index 000000000000..3e82eebc884f
--- /dev/null
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/sys/max_align_t.patch
@@ -0,0 +1,16 @@
+max_align_t is defined by GCC's stddef.h as well, but differently, which leads
+to a "conflicting declaration" error. Avoid defining it in GCC, falling back to
+the NetBSD-provided definition.
+
+--- a/sys/sys/stddef.h
++++ b/sys/sys/stddef.h
+@@ -103,6 +103,8 @@ typedef union {
+ 	long double _ld;
+ 	long long int _ll;
+ } max_align_t;
++#define __CLANG_MAX_ALIGN_T_DEFINED
++#define _GCC_MAX_ALIGN_T
+ #endif
+ 
+ #if defined(_BSD_WCHAR_T_) && !defined(__cplusplus)
+
