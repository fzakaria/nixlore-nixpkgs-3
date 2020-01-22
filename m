From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Wed, 22 Jan 2020 06:43:32 +0000
Message-ID: <77985.c577032960@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-577032960
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for the `gcc5`:

```diff
diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index f68ddc81f81..05ce3477107 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -59,7 +59,18 @@ let majorVersion = "5";
     inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
     patches =
-      [ ../use-source-date-epoch.patch ]
+      [ ../use-source-date-epoch.patch
+        (fetchpatch {
+          name = "libsanitizer-avoidustat.h-glibc-2.28-part-1.patch";
+          url = "https://gitweb.gentoo.org/proj/gcc-patches.git/plain/5.5.0/gentoo/25_all_libsanitizer-avoidustat.h-glibc-2.28-part-1.patch?id=9bb182e056c527bebbd290a8c896196e47eb26eb";
+          sha256 = "1n67phr8gcrnaiq611kj9w0v8w24zsjaqsw8yh5bbl8fmw5nq3lx";
+        })
+        (fetchpatch {
+          name = "libsanitizer-avoidustat.h-glibc-2.28-part-2.patch";
+          url = "https://gitweb.gentoo.org/proj/gcc-patches.git/plain/5.5.0/gentoo/26_all_libsanitizer-avoidustat.h-glibc-2.28-part-2.patch?id=9bb182e056c527bebbd290a8c896196e47eb26eb";
+          sha256 = "0n21sfypax6agbv7c040jy2xiqx3lc430jksbz7a77dwxg3khwqz";
+        })
+      ]
       ++ optional (targetPlatform != hostPlatform) ../libstdc++-target.patch
       ++ optional noSysDirs ../no-sys-dirs.patch
       ++ optional langFortran ../gfortran-driving.patch
```
Like the previous one this is tested on top of #66528
