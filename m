From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublimetext3 fails to run
Date: Thu, 02 May 2019 23:56:18 +0000
Message-ID: <60807.c488872885@nixpkgs.nixlore.dev>
In-Reply-To: <60807@nixpkgs.nixlore.dev>
References: <60807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60807#issuecomment-488872885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can reproduce. However this test does not mind:
```patch

pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, coreutils }:
+{ stdenv, lib, coreutils, cairo }:
 
 stdenv.mkDerivation {
   name = "libredirect-0";
@@ -19,7 +19,7 @@
       libredirect.c
 
     if [ -n "$doInstallCheck" ]; then
-      $CC -Wall -std=c99 -O3 test.c -o test
+      $CC -Wall -std=c99 -O3 -ldl test.c -o test
     fi
   '';
 
@@ -42,7 +42,7 @@
   installCheckPhase = ''
     (
       source "$hook/nix-support/setup-hook"
-      NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true" ./test
+      LD_LIBRARY_PATH="${cairo}/lib" NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true" ./test
     )
   '';
 
--- a/pkgs/build-support/libredirect/test.c
+++ b/pkgs/build-support/libredirect/test.c
@@ -1,4 +1,5 @@
 #include <assert.h>
+#include <dlfcn.h>
 #include <fcntl.h>
 #include <spawn.h>
 #include <stdio.h>
@@ -26,6 +27,19 @@
     assert(waitpid(pid, NULL, 0) != -1);
 }
 
+void test_dlopen(void) {
+    void *cairo = dlopen("libcairo.so", RTLD_LAZY);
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
+
 void test_execv(void) {
     char *argv[] = {"true", NULL};
     assert(execv(TESTPATH, argv) == 0);
@@ -50,6 +64,7 @@
     assert(stat(TESTPATH, &testsb) != -1);
 
     test_spawn();
+    test_dlopen();
     test_execv();
 
     /* If all goes well, this is never reached because test_execv() replaces
```
If I change it just passthrough, Sublime starts:
```patch
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -171,5 +171,5 @@
 {
     void * (*__dlopen_real) (const char *, int) = dlsym(RTLD_NEXT, "dlopen");
     char buf[PATH_MAX];
-    return __dlopen_real(rewrite(filename, buf), flag);
+    return __dlopen_real(filename, flag);
 }
```
