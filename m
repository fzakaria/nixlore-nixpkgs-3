From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] glibc.passthru.tests.withCheck: Fix C++ tests on non-minimal-bootstrap systems
Date: Mon, 21 Dec 2026 06:13:29 +0000
Message-ID: <605356.patch.69881bc17907@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/69881bc179076973192b0419af90f568f556d23f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First: To check if the C++ compiler is usable for some tests, glibc asks it to link an executable with -static. On systems that
take the bootstrap-files path of bootstrapping, this fails with errors about lacking a suitable libc and libm, which results in
the configure system unsetting CXX but still setting up C++ tests to be built.
Tell glibc to not use -static in this check. -static not working doesn't seem to have any actual effect on the tests...

Second: On systems taking the bootstrap-files path of bootstrapping instead of the minimal-bootstrap one, libstdc++.so is in a
different store path than libgcc_s.so. Glibc assumes that they're next to each other while accumulating RPATH entries for
linking its tests, so any C++ test (linked with -lstdc++) fails to find the compiler's libstdc++.so at runtime.
Add a patch to ask the compiler to find libstdc++.so, and add its dirname to the RPATH entries list.

These two together fix glibc.passthru.tests.withCheck on aarch64-linux and powerpc64-linux (ignoring load-related issues with tests).
---
 .../glibc/2001-glibc-find-libstdc++-dir.patch     | 15 +++++++++++++++
 pkgs/development/libraries/glibc/default.nix      |  9 +++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/glibc/2001-glibc-find-libstdc++-dir.patch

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
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index e21ce06f8d38..7fda2f55af6a 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -231,6 +231,15 @@ in
             patches = (attrs.patches or [ ]) ++ [
               # Match common.nix patch to libidn2
               (replaceVars ./fix-libidn2-path-tests.patch { libidn2 = lib.getLib libidn2; })
+
+              # libstdc++ on non-minimal-bootstrap platforms is not in the same location as libgcc_s.so, breaks C++ test linking
+              ./2001-glibc-find-libstdc++-dir.patch
+            ];
+
+            configureFlags = (attrs.configureFlags or [ ]) ++ [
+              # Static linkage *check* fails on non-minimal-bootstrap platforms, but the only test --disable-static-c++-tests
+              # affects works nonetheless, and this check failing also rips away CXX for all the other C++ tests...
+              (lib.strings.enableFeature false "static-c++-link-check")
             ];
 
             installCheckInputs = (attrs.installCheckInputs or [ ]) ++ lib.optionals (libgcc != null) [ libgcc ];
