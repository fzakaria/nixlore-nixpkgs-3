From: "Marko Durkovic" <marko@miding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/41] cygwin: libffi
Date: Tue, 26 May 2015 10:35:20 +0000
Message-ID: <8003.patch.f5a8f1a3d135@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/f5a8f1a3d1355ecc273f0685eab0fec5724f8ec5
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libffi/3.0.12-cygwin.patch      | 22 +++++++++++++++++++
 pkgs/development/libraries/libffi/default.nix |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/libffi/3.0.12-cygwin.patch

diff --git a/pkgs/development/libraries/libffi/3.0.12-cygwin.patch b/pkgs/development/libraries/libffi/3.0.12-cygwin.patch
new file mode 100644
index 000000000000..f2f18bd07d03
--- /dev/null
+++ b/pkgs/development/libraries/libffi/3.0.12-cygwin.patch
@@ -0,0 +1,22 @@
+--- origsrc/src/x86/ffi.c	2013-02-11 13:24:18.000000000 -0600
++++ src/src/x86/ffi.c	2013-03-12 23:22:18.267762700 -0500
+@@ -28,7 +28,7 @@
+    DEALINGS IN THE SOFTWARE.
+    ----------------------------------------------------------------------- */
+ 
+-#if !defined(__x86_64__) || defined(_WIN64)
++#if !defined(__x86_64__) || defined(_WIN64) || defined(__CYGWIN__)
+ 
+ #ifdef _WIN64
+ #include <windows.h>
+--- origsrc/src/x86/win64.S	2013-02-11 13:24:18.000000000 -0600
++++ src/src/x86/win64.S	2013-03-13 04:50:09.526614600 -0500
+@@ -295,7 +295,7 @@ SYMBOL_NAME(ffi_closure_win64):
+ 	mov	%rax, %rcx	# context is first parameter
+ 	mov	%rsp, %rdx	# stack is second parameter
+ 	add	$48, %rdx	# point to start of arguments
+-	mov	$SYMBOL_NAME(ffi_closure_win64_inner), %rax
++	lea	SYMBOL_NAME(ffi_closure_win64_inner)(%rip), %rax
+ 	callq	*%rax		# call the real closure function
+ 	add	$40, %rsp
+ 	movq	%rax, %xmm0	# If the closure returned a float,
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index bc15e88ba2f8..ff3a19ee7caf 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0dya49bnhianl0r65m65xndz6ls2jn1xngyn72gd28ls3n7bnvnh";
   };
 
+  patches = stdenv.lib.optional stdenv.isCygwin ./3.0.12-cygwin.patch;
+
   buildInputs = stdenv.lib.optional doCheck dejagnu;
 
   configureFlags = [
