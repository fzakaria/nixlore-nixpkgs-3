From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: fix build with glibc 2.30
Date: Sun, 01 Mar 2020 09:32:52 +0000
Message-ID: <81427.patch.2c5edc1a693e@nixpkgs.nixlore.dev>
In-Reply-To: <81427@nixpkgs.nixlore.dev>
References: <81427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81427/commits/2c5edc1a693e12f7844ab584d83d35ebbb457cb2
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix   |  3 +++
 .../misc/megasync/fix-breakpad.patch          | 25 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/megasync/fix-breakpad.patch

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 6e51e3cda762..4243d0dc0320 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -68,6 +68,9 @@ mkDerivation rec {
     ./noinstall-distro-version.patch
     # megasync target is not part of the install rule thanks to a commented block
     ./install-megasync.patch
+    # https://github.com/meganz/MEGAsync/issues/366
+    # https://chromium.googlesource.com/breakpad/breakpad/+/7e3c165000d44fa153a3270870ed500bc8bbb461%5E%21/#F0
+    ./fix-breakpad.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/applications/misc/megasync/fix-breakpad.patch b/pkgs/applications/misc/megasync/fix-breakpad.patch
new file mode 100644
index 000000000000..5c726bf58aae
--- /dev/null
+++ b/pkgs/applications/misc/megasync/fix-breakpad.patch
@@ -0,0 +1,25 @@
+diff -ur source-a/src/MEGASync/google_breakpad/client/linux/handler/exception_handler.cc source-b/src/MEGASync/google_breakpad/client/linux/handler/exception_handler.cc
+--- source-a/src/MEGASync/google_breakpad/client/linux/handler/exception_handler.cc	1970-01-01 09:00:01.000000000 +0900
++++ source-b/src/MEGASync/google_breakpad/client/linux/handler/exception_handler.cc	2020-03-01 18:18:09.142104648 +0900
+@@ -103,12 +103,6 @@
+ #define PR_SET_PTRACER 0x59616d61
+ #endif
+ 
+-// A wrapper for the tgkill syscall: send a signal to a specific thread.
+-static int tgkill(pid_t tgid, pid_t tid, int sig) {
+-  return syscall(__NR_tgkill, tgid, tid, sig);
+-  return 0;
+-}
+-
+ namespace google_breakpad {
+ 
+ namespace {
+@@ -347,7 +341,7 @@
+     // In order to retrigger it, we have to queue a new signal by calling
+     // kill() ourselves.  The special case (si_pid == 0 && sig == SIGABRT) is
+     // due to the kernel sending a SIGABRT from a user request via SysRQ.
+-    if (tgkill(getpid(), syscall(__NR_gettid), sig) < 0) {
++    if (sys_tgkill(getpid(), syscall(__NR_gettid), sig) < 0) {
+       // If we failed to kill ourselves (e.g. because a sandbox disallows us
+       // to do so), we instead resort to terminating our process. This will
+       // result in an incorrect exit code.
