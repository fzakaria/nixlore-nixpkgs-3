From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc.passthru.tests.withCheck on {aarch64,powerpc64}-linux
Date: Tue, 15 Dec 2026 23:15:14 +0000
Message-ID: <601978.c7753034908@nixpkgs.nixlore.dev>
In-Reply-To: <601978@nixpkgs.nixlore.dev>
References: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7753034908
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/development/libraries/glibc/2001-glibc-find-libstdc++-dir.patch b/pkgs/development/libraries/glibc/2001-glibc-find-libstdc++-dir.patch
new file mode 100644
index 000000000000..682bb5c7d171
--- /dev/null
+++ b/pkgs/development/libraries/glibc/2001-glibc-find-libstdc++-dir.patch
@@ -0,0 +1,15 @@
+diff --git a/Makeconfig b/Makeconfig
+index a91a5c81a4..7cdc98c6ae 100644
+--- a/Makeconfig
++++ b/Makeconfig
+@@ -647,8 +647,9 @@ link-libc-printers-tests = $(link-libc-rpath) \
+ 
+ # This is how to find at build-time things that will be installed there.
+ rpath-dirs = math elf dlfcn nss nis rt resolv mathvec support misc debug
++libstdcxx-dir = $(dir $(shell $(CC) -print-file-name=libstdc++.so))
+ rpath-link = \
+-$(common-objdir):$(subst $(empty) ,:,$(patsubst ../$(subdir),.,$(rpath-dirs:%=$(common-objpfx)%))):$(gnulib-extralibdir)
++$(common-objdir):$(subst $(empty) ,:,$(patsubst ../$(subdir),.,$(rpath-dirs:%=$(common-objpfx)%))):$(gnulib-extralibdir):$(libstdcxx-dir)
+ else  # build-static
+ link-libc = $(common-objpfx)libc.a $(otherlibs) $(gnulib) $(common-objpfx)libc.a $(gnulib)
+ link-libc-tests = $(common-objpfx)libc.a $(otherlibs) $(gnulib-tests) $(common-objpfx)libc.a $(gnulib-tests)
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 39e6512bf9d6..0f3e7d92a941 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -116,6 +116,9 @@ stdenv.mkDerivation (
       # enable parallel & reproducible build of glibcLocales
       ./0001-localedata-allow-reproducible-parallel-install-of-lo.patch
       ./0002-Makeconfig-make-inst_complocaledir-overridable.patch
+
+      # libstdc++ on non-minimal-bootstrap platforms is not in the same location as libgcc_s.so, breaks C++ test linking otherwise
+      ./2001-glibc-find-libstdc++-dir.patch
     ]
     /*
       NVCC does not support ARM intrinsics. Since <math.h> is pulled in by almost
@@ -176,6 +179,9 @@ stdenv.mkDerivation (
       (lib.withFeatureAs withLinuxHeaders "headers" "${linuxHeaders}/include")
       (lib.enableFeature profilingLibraries "profile")
       "--enable-fortify-source"
+      # Static linkage *check* fails on non-minimal-bootstrap platforms, but the only test --disable-static-c++-tests
+      # affects works nonetheless, and this check failing also rips away CXX for all the other C++ tests...
+      (lib.strings.enableFeature false "static-c++-link-check")
     ]
     ++ lib.optionals (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64) [
       # This feature is currently supported on
```
This fixes the issue on aarch64-linux:
```
                === Summary of results ===
   5896 PASS
    350 UNSUPPORTED
     16 XFAIL
make[2]: Leaving directory '/build/glibc-2.44'
make[1]: Leaving directory '/build/glibc-2.44'
installCheckPhase completed in 1 hours 46 minutes 52 seconds
```
Will let my powerpc64-linux system test this overnight. Alternatively, maybe we could `substituteInPlace` all instances of `-lstdc++` (which is affected by the `-Wl,-rpath-link=`) with `$(shell $(CC) -print-file-name=libstdc++.so)`? I *think* that would embed the full path, and should work despite the library not being on the overridden RPATH?
