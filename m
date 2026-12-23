From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nut: backport two-stage background() split for USB drivers
Date: Wed, 23 Dec 2026 03:35:46 +0000
Message-ID: <606259.patch.fa995de099df@nixpkgs.nixlore.dev>
In-Reply-To: <606259@nixpkgs.nixlore.dev>
References: <606259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606259/commits/fa995de099df56c563f7c1dbfd9aa27e28997dab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports upstream commit f8962ee331074f959b699b08a118e012e1c8cc43
(networkupstools/nut PR #3437, merged 2026-07-21, milestone 2.8.6 which
is unreleased; nut 2.8.5 does not contain it).

Splits background() into background_fork() + background_child() so the
libusb thread created during driver init only exists in the daemon
process. Before this, `systemctl stop upsdrv` hung until the 90s stop
timeout and the driver was SIGKILLed, delaying reboots and
low-battery shutdowns.

The patch file is the verbatim upstream commit, applied with patch -p1
(±2 lines offset against nut 2.8.5).

Fixes #588690.

Assisted-by: OpenCode (Inkling 2 Small Free)
(cherry picked from commit 4aa16f0d8dc71e739b3e63c408faba8ec1f4fdef)
---
 pkgs/by-name/nu/nut/package.nix               |   8 +
 .../nu/nut/split-background-two-stages.patch  | 180 ++++++++++++++++++
 2 files changed, 188 insertions(+)
 create mode 100644 pkgs/by-name/nu/nut/split-background-two-stages.patch

diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index d203a3e12292..f887efbae155 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -76,6 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
     # https://github.com/networkupstools/nut/pull/3499 , but does not apply cleanly
     ./CVE-2026-54161.patch
+
+    # Backport of upstream commit f8962ee331074f959b699b08a118e012e1c8cc43
+    # (networkupstools/nut PR #3437, merged into master 2026-07-21, milestone
+    # 2.8.6 which is unreleased): split background() into background_fork()
+    # + background_child() so the libusb thread created during driver init only
+    # exists in the daemon process. Without this, `systemctl stop upsdrv` hangs
+    # until the 90s stop timeout and the driver is SIGKILLed.
+    ./split-background-two-stages.patch
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/nu/nut/split-background-two-stages.patch b/pkgs/by-name/nu/nut/split-background-two-stages.patch
new file mode 100644
index 000000000000..f73b92de62d3
--- /dev/null
+++ b/pkgs/by-name/nu/nut/split-background-two-stages.patch
@@ -0,0 +1,180 @@
+From f8962ee331074f959b699b08a118e012e1c8cc43 Mon Sep 17 00:00:00 2001
+From: Doug Nazar <nazard@nazar.ca>
+Date: Tue, 12 May 2026 17:14:38 -0400
+Subject: [PATCH] drivers/main.c: Split backgrounding driver into two stages
+
+This is needed in particular with libusb on linux as it will create
+a thread to handle either netlink or udev messages. If this is created
+before we background, the driver will hang during exit trying to join
+the non-existant thread in the new process. Shows this warning while
+stopping the driver.
+
+Stopping /run/nut/usbhid-ups-xxxx.pid failed, retrying harder: Success
+
+Signed-off-by: Doug Nazar <nazard@nazar.ca>
+---
+ common/common.c  | 46 ++++++++++++++++++++++++++++++----------------
+ drivers/main.c   | 40 ++++++++++++++++++++++++++++++++++++++++
+ include/common.h |  4 ++++
+ 3 files changed, 74 insertions(+), 16 deletions(-)
+
+diff --git a/common/common.c b/common/common.c
+index ef9e68f71e..97f47fef5f 100644
+--- a/common/common.c
++++ b/common/common.c
+@@ -797,30 +797,25 @@ void open_syslog(const char *progname)
+ #endif	/* WIN32 */
+ }
+ 
+-/* close ttys and become a daemon */
+-void background(void)
++int background_fork(void)
+ {
+-	/* Normally we enable SYSLOG and disable STDERR,
+-	 * unless NUT_DEBUG_SYSLOG envvar interferes as
+-	 * interpreted in syslog_is_disabled() method: */
+-	int	syslog_disabled = syslog_is_disabled(),
+-		stderr_disabled = (syslog_disabled == 0 || syslog_disabled == 2);
++	int	pid = 0;
+ 
+ #ifndef WIN32
+-	int	pid;
+-
+ 	if ((pid = fork()) < 0)
+ 		fatal_with_errno(EXIT_FAILURE, "Unable to enter background");
+ #endif	/* !WIN32 */
+ 
+-	if (!syslog_disabled)
+-		/* not disabled: NUT_DEBUG_SYSLOG is unset or invalid */
+-		xbit_set(&upslog_flags, UPSLOG_SYSLOG);
+-	if (stderr_disabled)
+-		/* NUT_DEBUG_SYSLOG="none" or unset/invalid */
+-		xbit_clear(&upslog_flags, UPSLOG_STDERR);
++	return pid;
++}
+ 
++/* close ttys and become a daemon */
++void background(void)
++{
+ #ifndef WIN32
++	int	pid;
++
++	pid = background_fork();
+ 	if (pid != 0) {
+ 		/* parent */
+ 		/* these are typically fds 0-2: */
+@@ -829,9 +824,28 @@ void background(void)
+ 		close(STDERR_FILENO);
+ 		_exit(EXIT_SUCCESS);
+ 	}
++#else	/* WIN32 */
++	NUT_WIN32_INCOMPLETE_MAYBE_NOT_APPLICABLE();
++#endif	/* WIN32 */
++	background_child();
++}
++
++void background_child(void)
++{
++	/* Normally we enable SYSLOG and disable STDERR,
++	 * unless NUT_DEBUG_SYSLOG envvar interferes as
++	 * interpreted in syslog_is_disabled() method: */
++	int	syslog_disabled = syslog_is_disabled(),
++		stderr_disabled = (syslog_disabled == 0 || syslog_disabled == 2);
+ 
+-	/* child */
++	if (!syslog_disabled)
++		/* not disabled: NUT_DEBUG_SYSLOG is unset or invalid */
++		xbit_set(&upslog_flags, UPSLOG_SYSLOG);
++	if (stderr_disabled)
++		/* NUT_DEBUG_SYSLOG="none" or unset/invalid */
++		xbit_clear(&upslog_flags, UPSLOG_STDERR);
+ 
++#ifndef WIN32
+ 	/* make fds 0-2 (typically) point somewhere defined */
+ # ifdef HAVE_DUP2
+ 	/* system can close (if needed) and (re-)open a specific FD number */
+diff --git a/drivers/main.c b/drivers/main.c
+index 6845ab0a8f..048f769f3d 100644
+--- a/drivers/main.c
++++ b/drivers/main.c
+@@ -2188,6 +2188,7 @@ int main(int argc, char **argv)
+ # ifndef WIN32
+ 	int	cmd = 0;
+ 	pid_t	oldpid = -1;
++	int	background_pipefd[2];
+ # else	/* WIN32 */
+ /* FIXME NUT_WIN32_INCOMPLETE : *actually* handle WIN32 builds too */
+ 	const char	* cmd = NULL;
+@@ -2995,6 +2996,33 @@ int main(int argc, char **argv)
+ 	 * when its a pdu! */
+ 	dstate_setinfo("device.type", "ups");
+ 
++#ifndef WIN32
++	if (foreground == 0) {
++		/* start backgrounding */
++		int ret, pid;
++
++		ret = pipe(background_pipefd);
++		if (ret)
++			fatal_with_errno(EXIT_FAILURE, "pipe creation failed");
++
++		pid = background_fork();
++		if (pid > 0) {
++			/* parent: wait for child to send success or exit */
++			char ch;
++
++			close(background_pipefd[1]);
++			// Wait for child
++			ret = read(background_pipefd[0], &ch, 1);
++
++			close(background_pipefd[0]);
++			close(STDIN_FILENO);
++			close(STDOUT_FILENO);
++			close(STDERR_FILENO);
++			_exit(ret == 1 ? EXIT_SUCCESS : EXIT_FAILURE);
++		}
++	}
++#endif
++
+ 	dstate_setinfo("driver.state", "init.device");
+ 	upsdrv_callbacks.upsdrv_initups();
+ 	dstate_setinfo("driver.state", "init.quiet");
+@@ -3192,11 +3220,23 @@ int main(int argc, char **argv)
+ 
+ 	switch (foreground) {
+ 		case 0:
++#ifndef WIN32
++			/* close handles */
++			background_child();
++
++			/* notify parent of success */
++			i = write(background_pipefd[1], "G", 1);
++			if (i < 1)
++				upslogx(LOG_ERR, "Unable to call parent pipe for shutdown");
++			close(background_pipefd[1]);
++#else
+ 			background();
++#endif
+ 			/* We had saved a PID before backgrounding, but
+ 			 * it changes when backgrounding - so save again
+ 			 */
+ 			writepid(pidfn);
++
+ 			break;
+ 
+ 		/* >0: Keep the initial PID; don't care about "!dump_data" here
+diff --git a/include/common.h b/include/common.h
+index d493ac7565..86e2721608 100644
+--- a/include/common.h
++++ b/include/common.h
+@@ -286,6 +286,10 @@ void open_syslog(const char *progname);
+ /* close ttys and become a daemon */
+ void background(void);
+ 
++/* Support functions for backgrounding */
++int background_fork(void);
++void background_child(void);
++
+ /* allow tagging the (forked) process in logs to ease debugging */
+ const char *getproctag(void);
+ /* save a copy of tag, or call with NULL to clean and free the internal buffer;
