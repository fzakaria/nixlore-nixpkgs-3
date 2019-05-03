From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: do not redirect dlopen by default
Date: Fri, 03 May 2019 15:42:53 +0000
Message-ID: <60869.patch.d063351e7006@nixpkgs.nixlore.dev>
In-Reply-To: <60869@nixpkgs.nixlore.dev>
References: <60869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60869/commits/d063351e7006cb0e412c891a58ad5fa28816eb6b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reasons unknown, some programs cannot handle dlopen being overridden,
even when no libraries are rewritten. See https://github.com/NixOS/nixpkgs/issues/60807

As a hack, let's disable dlopen redirection by default. We can investigate in the future.

Also adding a test for dlopen. It did not detect any issues.
---
 pkgs/build-support/libredirect/default.nix    | 14 +++++++++----
 pkgs/build-support/libredirect/libredirect.c  |  2 ++
 pkgs/build-support/libredirect/test.c         | 21 +++++++++++++++++++
 .../networking/network-manager/default.nix    |  2 +-
 4 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index 6e54e2a696c5..edd277ce8ff0 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, lib, coreutils }:
+{ stdenv, lib, coreutils, cairo
+
+# Some programs cannot handle dlopen being overridden,
+# even when no libraries are rewritten, for some reason.
+# https://github.com/NixOS/nixpkgs/issues/60807
+, redirectDlopen ? false
+}:
 
 stdenv.mkDerivation {
   name = "libredirect-0";
@@ -13,13 +19,13 @@ stdenv.mkDerivation {
   outputs = ["out" "hook"];
 
   buildPhase = ''
-    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
+    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared${lib.optionalString redirectDlopen " -DREDIRECT_DLOPEN"} \
       ${lib.optionalString stdenv.isDarwin "-Wl,-install_name,$out/lib/$libName"} \
       -o "$libName" \
       libredirect.c
 
     if [ -n "$doInstallCheck" ]; then
-      $CC -Wall -std=c99 -O3 test.c -o test
+      $CC -Wall -std=c99 -O3${lib.optionalString redirectDlopen " -ldl -DREDIRECT_DLOPEN"} test.c -o test
     fi
   '';
 
@@ -42,7 +48,7 @@ stdenv.mkDerivation {
   installCheckPhase = ''
     (
       source "$hook/nix-support/setup-hook"
-      NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true" ./test
+      NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true${lib.optionalString redirectDlopen ":/usr/lib/libcairo.so=${cairo}/lib/libcairo.so"}" ./test
     )
   '';
 
diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index dcf3a2016bc2..6cbd8a94912d 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -167,9 +167,11 @@ int execv(const char *path, char *const argv[])
     return execv_real(rewrite(path, buf), argv);
 }
 
+#ifdef REDIRECT_DLOPEN
 void *dlopen(const char *filename, int flag)
 {
     void * (*__dlopen_real) (const char *, int) = dlsym(RTLD_NEXT, "dlopen");
     char buf[PATH_MAX];
     return __dlopen_real(rewrite(filename, buf), flag);
 }
+#endif
diff --git a/pkgs/build-support/libredirect/test.c b/pkgs/build-support/libredirect/test.c
index b57664db3c19..c0d6a4b7c185 100644
--- a/pkgs/build-support/libredirect/test.c
+++ b/pkgs/build-support/libredirect/test.c
@@ -1,4 +1,7 @@
 #include <assert.h>
+#ifdef REDIRECT_DLOPEN
+#include <dlfcn.h>
+#endif
 #include <fcntl.h>
 #include <spawn.h>
 #include <stdio.h>
@@ -26,6 +29,21 @@ void test_spawn(void) {
     assert(waitpid(pid, NULL, 0) != -1);
 }
 
+#ifdef REDIRECT_DLOPEN
+void test_dlopen(void) {
+    void *cairo = dlopen("/usr/lib/libcairo.so", RTLD_LAZY);
+    assert(dlerror() == NULL);
+
+    int (*cairo_version)(void);
+    *(void **) (&cairo_version) = dlsym(cairo, "cairo_version");
+    assert(dlerror() == NULL);
+
+    assert(cairo_version() > 0);
+
+    assert(dlclose(cairo) == 0);
+}
+#endif
+
 void test_execv(void) {
     char *argv[] = {"true", NULL};
     assert(execv(TESTPATH, argv) == 0);
@@ -50,6 +68,9 @@ int main(void)
     assert(stat(TESTPATH, &testsb) != -1);
 
     test_spawn();
+#ifdef REDIRECT_DLOPEN
+    test_dlopen();
+#endif
     test_execv();
 
     /* If all goes well, this is never reached because test_execv() replaces
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index c4a34dc6a909..dde4637bd9d7 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -89,7 +89,7 @@ in stdenv.mkDerivation rec {
     patchShebangs libnm/generate-setting-docs.py
 
     substituteInPlace libnm/meson.build \
-      --subst-var-by DOCS_LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+      --subst-var-by DOCS_LD_PRELOAD "${libredirect.override { redirectDlopen = true; }}/lib/libredirect.so" \
       --subst-var-by DOCS_NIX_REDIRECTS "${placeholder "out"}/lib/libnm.so.0=$PWD/build/libnm/libnm.so.0"
   '';
 
