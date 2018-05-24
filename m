From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] busybox: patch to fix fsck exit code
Date: Thu, 24 May 2018 14:05:15 +0000
Message-ID: <41024.patch.3e9c74bd2570@nixpkgs.nixlore.dev>
In-Reply-To: <41024@nixpkgs.nixlore.dev>
References: <41024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41024/commits/3e9c74bd2570566022909fb9ccb94e3c036056bd
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #40174

Patch taken from upstream, added local copy
because fetchpatch doesn't work with fetchurlBoot.
---
 pkgs/os-specific/linux/busybox/default.nix    |  7 ++
 ...fix-incorrect-handling-of-child-exit.patch | 89 +++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/os-specific/linux/busybox/fsck-fix-incorrect-handling-of-child-exit.patch

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index e8972263f38d..5861aa8d9f29 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -47,6 +47,13 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./busybox-in-store.patch
+
+    # Fix fsck wrapper issue using upstream patch.
+    # Issue:
+    #   https://github.com/NixOS/nixpkgs/issues/40174
+    # Submitted upstream:
+    #   http://lists.busybox.net/pipermail/busybox/2018-May/086417.html
+    ./fsck-fix-incorrect-handling-of-child-exit.patch
   ];
 
   postPatch = "patchShebangs .";
diff --git a/pkgs/os-specific/linux/busybox/fsck-fix-incorrect-handling-of-child-exit.patch b/pkgs/os-specific/linux/busybox/fsck-fix-incorrect-handling-of-child-exit.patch
new file mode 100644
index 000000000000..c0901c5c64ba
--- /dev/null
+++ b/pkgs/os-specific/linux/busybox/fsck-fix-incorrect-handling-of-child-exit.patch
@@ -0,0 +1,89 @@
+From ccb8e4bc4fb74701d0d323d61e9359d8597a4272 Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Thu, 24 May 2018 15:26:28 +0200
+Subject: [PATCH] fsck: fix incorrect handling of child exit
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+In commit
+
+  c4fb8c6a - fsck: do not use statics
+
+not only statics were changed but also a couple of
+statics-unrelated changes were made.
+
+This included the handling of the child termination status
+as follows:
+
+    - if (WIFEXITED(status))
+    -   status = WEXITSTATUS(status);
+    - else if (WIFSIGNALED(status)) {
+    + status = WEXITSTATUS(status);
+    + if (WIFSIGNALED(status)) {
+
+This is wrong, should have used a different variable to hold exit code.
+
+Reported by Niklas Hambüchen <mail@nh2.me>.
+
+function                                             old     new   delta
+wait_one                                             294     282     -12
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+---
+ e2fsprogs/fsck.c | 17 +++++++++--------
+ 1 file changed, 9 insertions(+), 8 deletions(-)
+
+diff --git a/e2fsprogs/fsck.c b/e2fsprogs/fsck.c
+index 1c285bb92..f5aa3dbe4 100644
+--- a/e2fsprogs/fsck.c
++++ b/e2fsprogs/fsck.c
+@@ -414,7 +414,7 @@ static void kill_all_if_got_signal(void)
+ static int wait_one(int flags)
+ {
+ 	int status;
+-	int sig;
++	int exitcode;
+ 	struct fsck_instance *inst, *prev;
+ 	pid_t pid;
+ 
+@@ -448,15 +448,16 @@ static int wait_one(int flags)
+ 	}
+  child_died:
+ 
+-	status = WEXITSTATUS(status);
++	exitcode = WEXITSTATUS(status);
+ 	if (WIFSIGNALED(status)) {
++		unsigned sig;
+ 		sig = WTERMSIG(status);
+-		status = EXIT_UNCORRECTED;
++		exitcode = EXIT_UNCORRECTED;
+ 		if (sig != SIGINT) {
+ 			printf("Warning: %s %s terminated "
+-				"by signal %d\n",
++				"by signal %u\n",
+ 				inst->prog, inst->device, sig);
+-			status = EXIT_ERROR;
++			exitcode = EXIT_ERROR;
+ 		}
+ 	}
+ 
+@@ -492,12 +493,12 @@ static int wait_one(int flags)
+ 	else
+ 		G.instance_list = inst->next;
+ 	if (G.verbose > 1)
+-		printf("Finished with %s (exit status %d)\n",
+-			inst->device, status);
++		printf("Finished with %s (exit status %u)\n",
++			inst->device, exitcode);
+ 	G.num_running--;
+ 	free_instance(inst);
+ 
+-	return status;
++	return exitcode;
+ }
+ 
+ /*
+-- 
+2.17.0
+
