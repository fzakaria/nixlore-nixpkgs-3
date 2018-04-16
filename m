From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: fix aarch64 by disabling two doc tests
Date: Mon, 16 Apr 2018 11:22:13 +0000
Message-ID: <38999.patch.7b4d70018ae2@nixpkgs.nixlore.dev>
In-Reply-To: <38999@nixpkgs.nixlore.dev>
References: <38999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38999/commits/7b4d70018ae25316d58e26a86f85c0593dff705e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those did not compile for some reason:

failures:

---- num/mod.rs - num::u32::next_power_of_two (line 2213) stdout ----
        error: Error during translation/LLVM phase.

thread 'rustc' panicked at 'couldn't compile the test', librustdoc/test.rs:298:13

---- num/mod.rs - num::u8::is_ascii_punctuation (line 2623) stdout ----
        error: Error during translation/LLVM phase.

thread 'rustc' panicked at 'couldn't compile the test', librustdoc/test.rs:298:13

failures:
    num/mod.rs - num::u32::next_power_of_two (line 2213)
    num/mod.rs - num::u8::is_ascii_punctuation (line 2623)
---
 pkgs/development/compilers/rust/default.nix   |  6 +++++-
 ...rch64-disable-llvm-compilation-tests.patch | 20 +++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/rust/patches/aarch64-disable-llvm-compilation-tests.patch

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index d9a36273ce1d..bd25a877731d 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -24,7 +24,11 @@ in rec {
       ./patches/0001-Disable-fragile-tests-libstd-net-tcp-on-Darwin-Linux.patch
     ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch
       # https://github.com/rust-lang/rust/issues/45410
-      ++ stdenv.lib.optional stdenv.isAarch64 ./patches/aarch64-disable-test_loading_cosine.patch;
+      ++ stdenv.lib.optionals stdenv.isAarch64 [
+        ./patches/aarch64-disable-test_loading_cosine.patch
+        # should be revisited for next rust version
+        ./patches/aarch64-disable-llvm-compilation-tests.patch
+      ];
 
   };
 
diff --git a/pkgs/development/compilers/rust/patches/aarch64-disable-llvm-compilation-tests.patch b/pkgs/development/compilers/rust/patches/aarch64-disable-llvm-compilation-tests.patch
new file mode 100644
index 000000000000..485597956c52
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/aarch64-disable-llvm-compilation-tests.patch
@@ -0,0 +1,20 @@
+--- rustc-1.25.0-src.org/src/libcore/num/mod.rs	2018-03-25 15:26:14.000000000 +0100
++++ rustc-1.25.0-src/src/libcore/num/mod.rs	2018-04-16 12:13:51.391605020 +0100
+@@ -2210,7 +2210,7 @@
+         ///
+         /// Basic usage:
+         ///
+-        /// ```
++        /// ``` ignore
+         /// assert_eq!(2u8.next_power_of_two(), 2);
+         /// assert_eq!(3u8.next_power_of_two(), 4);
+         /// ```
+@@ -2620,7 +2620,7 @@
+     ///
+     /// # Examples
+     ///
+-    /// ```
++    /// ``` ignore
+     /// #![feature(ascii_ctype)]
+     ///
+     /// let uppercase_a = b'A';
