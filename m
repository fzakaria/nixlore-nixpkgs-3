From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hugs: fix the library build on FreeBSD
Date: Mon, 21 Dec 2026 10:53:49 +0000
Message-ID: <605435.patch.12752120d4e0@nixpkgs.nixlore.dev>
In-Reply-To: <605435@nixpkgs.nixlore.dev>
References: <605435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605435/commits/12752120d4e05331daebbcedd704cee9d048efec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/hu/hugs/execvpe.patch | 58 ++++++++++++++++++++++++++++++
 pkgs/by-name/hu/hugs/package.nix   |  2 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/hu/hugs/execvpe.patch

diff --git a/pkgs/by-name/hu/hugs/execvpe.patch b/pkgs/by-name/hu/hugs/execvpe.patch
new file mode 100644
index 000000000000..d0b9eada996a
--- /dev/null
+++ b/pkgs/by-name/hu/hugs/execvpe.patch
@@ -0,0 +1,58 @@
+Rename base's own execvpe, which clashes with the execvpe that FreeBSD's
+unistd.h declares since 14.1 and glibc's declares with _GNU_SOURCE.  The
+libraries keep using their own implementation on every platform, under the
+__hscore_ prefix of HsBase.h's other helpers.
+
+--- a/packages/base/cbits/execvpe.c
++++ b/packages/base/cbits/execvpe.c
+@@ -54,7 +54,7 @@
+  */
+ 
+ int
+-execvpe(char *name, char *const argv[], char **envp)
++__hscore_execvpe(char *name, char *const argv[], char **envp)
+ {
+     register int lp, ln;
+     register char *p;
+--- a/packages/base/cbits/runProcess.c
++++ b/packages/base/cbits/runProcess.c
+@@ -70,7 +70,7 @@
+ 	dup2 (fdStdError,  STDERR_FILENO);
+ 	
+ 	if (environment) {
+-	    execvpe(args[0], args, environment);
++	    __hscore_execvpe(args[0], args, environment);
+ 	} else {
+ 	    execvp(args[0], args);
+ 	}
+@@ -135,7 +135,7 @@
+ 	
+ 	/* the child */
+ 	if (environment) {
+-	    execvpe(args[0], args, environment);
++	    __hscore_execvpe(args[0], args, environment);
+ 	} else {
+ 	    execvp(args[0], args);
+ 	}
+--- a/packages/base/include/HsBase.h
++++ b/packages/base/include/HsBase.h
+@@ -151,7 +151,7 @@
+ 
+ #if !defined(_MSC_VER) && !defined(__MINGW32__) && !defined(_WIN32)
+ /* in execvpe.c */
+-extern int execvpe(char *name, char *const argv[], char **envp);
++extern int __hscore_execvpe(char *name, char *const argv[], char **envp);
+ extern void pPrPr_disableITimers (void);
+ #endif
+ 
+--- a/packages/base/System/Process/Internals.hs
++++ b/packages/base/System/Process/Internals.hs
+@@ -154,7 +154,7 @@
+ foreign import ccall unsafe "pPrPr_disableITimers"
+   pPrPr_disableITimers :: IO ()
+ 
+-foreign import ccall unsafe "execvpe"
++foreign import ccall unsafe "__hscore_execvpe"
+   c_execvpe :: CString -> Ptr CString -> Ptr CString -> IO CInt
+ 
+ #endif
diff --git a/pkgs/by-name/hu/hugs/package.nix b/pkgs/by-name/hu/hugs/package.nix
index c214d2c3c9ca..3dc7a4d9c97d 100644
--- a/pkgs/by-name/hu/hugs/package.nix
+++ b/pkgs/by-name/hu/hugs/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation {
     hash = "sha256-g6/4kmdWKGDIu5PXVfP8O6Fl3v4bstXWAVkoxZiS6qo=";
   };
 
+  patches = [ ./execvpe.patch ];
+
   nativeBuildInputs = [ bison ];
 
   env.NIX_CFLAGS_COMPILE = toString [
