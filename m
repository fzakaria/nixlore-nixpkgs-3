From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/41] cygwin: update libffi cygwin patch for 3.2.1 version
Date: Tue, 26 May 2015 10:35:38 +0000
Message-ID: <8003.patch.0c83551c66df@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/0c83551c66df446e5c05a87ff11e0a992df29e74
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libffi/3.0.12-cygwin.patch      | 22 -------------------
 .../libraries/libffi/3.2.1-cygwin.patch       | 10 +++++++++
 pkgs/development/libraries/libffi/default.nix |  6 +++--
 3 files changed, 14 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/libraries/libffi/3.0.12-cygwin.patch
 create mode 100644 pkgs/development/libraries/libffi/3.2.1-cygwin.patch

diff --git a/pkgs/development/libraries/libffi/3.0.12-cygwin.patch b/pkgs/development/libraries/libffi/3.0.12-cygwin.patch
deleted file mode 100644
index f2f18bd07d03..000000000000
--- a/pkgs/development/libraries/libffi/3.0.12-cygwin.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- origsrc/src/x86/ffi.c	2013-02-11 13:24:18.000000000 -0600
-+++ src/src/x86/ffi.c	2013-03-12 23:22:18.267762700 -0500
-@@ -28,7 +28,7 @@
-    DEALINGS IN THE SOFTWARE.
-    ----------------------------------------------------------------------- */
- 
--#if !defined(__x86_64__) || defined(_WIN64)
-+#if !defined(__x86_64__) || defined(_WIN64) || defined(__CYGWIN__)
- 
- #ifdef _WIN64
- #include <windows.h>
---- origsrc/src/x86/win64.S	2013-02-11 13:24:18.000000000 -0600
-+++ src/src/x86/win64.S	2013-03-13 04:50:09.526614600 -0500
-@@ -295,7 +295,7 @@ SYMBOL_NAME(ffi_closure_win64):
- 	mov	%rax, %rcx	# context is first parameter
- 	mov	%rsp, %rdx	# stack is second parameter
- 	add	$48, %rdx	# point to start of arguments
--	mov	$SYMBOL_NAME(ffi_closure_win64_inner), %rax
-+	lea	SYMBOL_NAME(ffi_closure_win64_inner)(%rip), %rax
- 	callq	*%rax		# call the real closure function
- 	add	$40, %rsp
- 	movq	%rax, %xmm0	# If the closure returned a float,
diff --git a/pkgs/development/libraries/libffi/3.2.1-cygwin.patch b/pkgs/development/libraries/libffi/3.2.1-cygwin.patch
new file mode 100644
index 000000000000..f3b38dbd1c16
--- /dev/null
+++ b/pkgs/development/libraries/libffi/3.2.1-cygwin.patch
@@ -0,0 +1,10 @@
+--- libffi-3.2.1/src/closures.c	2014-11-08 13:47:24.000000000 +0100
++++ libffi-3.2.1/src/closures.c	2015-05-19 10:15:50.059325900 +0200
+@@ -212,6 +212,7 @@
+ #include <sys/mman.h>
+ 
+ /* Cygwin is Linux-like, but not quite that Linux-like.  */
++#define is_emutramp_enabled() 0
+ #define is_selinux_enabled() 0
+ 
+ #endif /* !defined(X86_WIN32) && !defined(X86_WIN64) */
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index ff3a19ee7caf..535ebf0b358e 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -8,10 +8,12 @@ stdenv.mkDerivation rec {
     sha256 = "0dya49bnhianl0r65m65xndz6ls2jn1xngyn72gd28ls3n7bnvnh";
   };
 
-  patches = stdenv.lib.optional stdenv.isCygwin ./3.0.12-cygwin.patch;
-
   buildInputs = stdenv.lib.optional doCheck dejagnu;
 
+  patches = stdenv.lib.optionals stdenv.isCygwin [
+    ./3.2.1-cygwin.patch
+  ];
+
   configureFlags = [
     "--with-gcc-arch=generic" # no detection of -march= or -mtune=
     "--enable-pax_emutramp"
