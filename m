From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Libsystem: remove i386 symbols not present on macOS 10.12.6
Date: Fri, 03 Mar 2017 05:40:35 +0000
Message-ID: <23432.patch.145f4dd460ea@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432/commits/145f4dd460eaa6fe8530733d1ff6c42301e907b6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was obtained by running gen_symb_lists.sh and only committing negative parts of the diff. No changes were needed for x86_64 because they were mostly included in d8a0307a5 ('[darwin.stdenv] Fix to work on Sierra').
---
 .../apple-source-releases/Libsystem/system_c_symbols_i386    | 5 -----
 .../Libsystem/system_kernel_symbols_i386                     | 4 ----
 2 files changed, 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_c_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_c_symbols_i386
index 4a18b63dff15..79ea107e176c 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_c_symbols_i386
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_c_symbols_i386
@@ -240,11 +240,6 @@ __os_assumes_log_ctx
 __os_avoid_tail_call
 __os_debug_log
 __os_debug_log_error_str
-__osx_assert_log
-__osx_assert_log_ctx
-__osx_assumes_log
-__osx_assumes_log_ctx
-__osx_avoid_tail_call
 __putenvp
 __pututxline
 __rand48_add
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
index dcff3475ba7f..e2f1d15e635a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
@@ -16,7 +16,6 @@ ___bsdthread_terminate
 ___carbon_delete
 ___chmod
 ___chmod_extended
-___chud
 ___close
 ___close_nocancel
 ___coalition
@@ -35,7 +34,6 @@ ___fchmod_extended
 ___fcntl
 ___fcntl_nocancel
 ___fork
-___fsgetpath
 ___fstat64_extended
 ___fstat_extended
 ___fsync
@@ -147,7 +145,6 @@ ___recvfrom_nocancel
 ___recvmsg
 ___recvmsg_nocancel
 ___rename
-___rename_ext
 ___renameat
 ___rmdir
 ___sandbox_me
@@ -192,7 +189,6 @@ ___sigsuspend
 ___sigsuspend_nocancel
 ___sigwait
 ___socketpair
-___stack_snapshot
 ___stat64_extended
 ___stat_extended
 ___syscall
