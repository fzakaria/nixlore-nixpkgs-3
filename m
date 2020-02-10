From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix canon-cups-ufr2 for previously broken printers
Date: Mon, 10 Feb 2020 05:22:14 +0000
Message-ID: <79689.patch.9e6afcb4e3f0@nixpkgs.nixlore.dev>
In-Reply-To: <79689@nixpkgs.nixlore.dev>
References: <79689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79689/commits/9e6afcb4e3f053daee621d2bfae8b717be51d44a
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ufr2 driver relies on black-box binaries from Canon, with baked-in
FHS assumptions. Previously, a `LD_PRELOAD` shim has been used to adapt
calls to some libc functions and correct the path arguments passed.
Unfortunately, this hack doesn't work for all printers; some of the
Canon libraries rely on invoking syscalls directly, and can't be
mollified with `ld.so` tricks.

And so blacker arts were needed. Introduce a wrapper that uses `ptrace`
to intercept all syscalls performed by the binary; when a supported
syscall is identified, read its path argument from the binary's address
space, see if it's a broken FHS path, and if necessary inject a
corrected path into the process's address space before allowing the
fixed-up syscall to proceed.

This has some pros and cons. The cons:
- `ptrace` is sometimes restricted (it's allowed under the default NixOS
  config though)
- there's a minor performance penalty (syscalls cost several times as
  much)
- it's crazy (this binary doesn't seem to do any of the things that
  might break it, though)
The pros:
- got my D530 working (just in time to print that shipping label...)
- it's a general solution; it should work for any printer that uses this
  driver, and it should work for future versions of the driver
---
 pkgs/misc/cups/drivers/canon/default.nix |   9 +-
 pkgs/misc/cups/drivers/canon/preload.c   |  81 -----------
 pkgs/misc/cups/drivers/canon/vfhs.c      | 172 +++++++++++++++++++++++
 3 files changed, 175 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/misc/cups/drivers/canon/preload.c
 create mode 100644 pkgs/misc/cups/drivers/canon/vfhs.c

diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
index adc4ead94b79..8ed158fab5cd 100644
--- a/pkgs/misc/cups/drivers/canon/default.nix
+++ b/pkgs/misc/cups/drivers/canon/default.nix
@@ -124,14 +124,11 @@ stdenv.mkDerivation {
     patchelf --interpreter "$(cat ${i686_NIX_GCC}/nix-support/dynamic-linker)" --set-rpath "$out/lib32" $out/bin/c3pldrv
 
     # c3pldrv is programmed with fixed paths that point to "/usr/{bin,lib.share}/..."
-    # preload32 wrappes all necessary function calls to redirect the fixed paths
-    # into $out.
     mkdir -p $out/libexec
-    preload32=$out/libexec/libpreload32.so
-    ${i686_NIX_GCC}/bin/gcc -shared ${./preload.c} -o $preload32 -ldl -DOUT=\"$out\" -fPIC
+    mv $out/bin/c3pldrv $out/bin/.c3pldrv-real
+    ${i686_NIX_GCC}/bin/gcc -m32 ${./vfhs.c} -o $out/bin/c3pldrv -DOUT=\"$out\" -DEXEC=\"$out/bin/.c3pldrv-real\"
     wrapProgram "$out/bin/c3pldrv" \
-      --set PRELOAD_DEBUG 1 \
-      --set LD_PRELOAD $preload32 \
+      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ pkgsi686Linux.stdenv.cc.cc.lib ]} \
       --prefix LD_LIBRARY_PATH : "$out/lib32"
 
 
diff --git a/pkgs/misc/cups/drivers/canon/preload.c b/pkgs/misc/cups/drivers/canon/preload.c
deleted file mode 100644
index f3a30063a6e3..000000000000
--- a/pkgs/misc/cups/drivers/canon/preload.c
+++ /dev/null
@@ -1,81 +0,0 @@
-/*
- * LD_PRELOAD trick to make c3pldrv handle the absolute path to /usr/{bin,lib,share)}.
- * As c3pldrv is a 32 bit executable, /lib will be rewritten to /lib32.
- *
- * Usage:
- *   gcc -shared -fPIC -DOUT="$out" preload.c -o preload.so -ldl
- *   LD_PRELOAD=$PWD/preload.so ./c3pldrv
- */
-
-#define _GNU_SOURCE
-#include <stdio.h>
-#include <stdlib.h>
-#include <string.h>
-#include <unistd.h>
-#include <fcntl.h>
-#include <dlfcn.h>
-#include <limits.h>
-
-#ifndef OUT
-#error Missing OUT define - path to the installation directory.
-#endif
-
-typedef void *(*dlopen_func_t)(const char *filename, int flag);
-typedef int (*open_func_t)(const char *pathname, int flags, ...);
-typedef int (*execv_func_t)(const char *path, char *const argv[]);
-
-
-void *dlopen(const char *filename, int flag)
-{
-	dlopen_func_t orig_dlopen;
-	const char *new_filename;
-	char buffer[PATH_MAX];
-
-	orig_dlopen = (dlopen_func_t)dlsym(RTLD_NEXT, "dlopen");
-
-	new_filename = filename;
-	if (strncmp("/usr/lib", filename, 8) == 0) {
-		snprintf(buffer, PATH_MAX, OUT "/lib32%s", filename+8);
-		buffer[PATH_MAX-1] = '\0';
-		new_filename = buffer;
-	}
-	
-	return orig_dlopen(new_filename, flag);
-}
-
-int open(const char *pathname, int flags, ...)
-{
-	open_func_t orig_open;
-	const char *new_pathname;
-	char buffer[PATH_MAX];
-
-	orig_open = (open_func_t)dlsym(RTLD_NEXT, "open");
-
-	new_pathname = pathname;
-	if (strncmp("/usr/share", pathname, 10) == 0) {
-		snprintf(buffer, PATH_MAX, OUT "%s", pathname+4);
-		buffer[PATH_MAX-1] = '\0';
-		new_pathname = buffer;
-	}
-	
-	return orig_open(new_pathname, flags);
-}
-
-int execv(const char *path, char *const argv[])
-{
-	execv_func_t orig_execv;
-	const char *new_path;
-	char buffer[PATH_MAX];
-
-	orig_execv = (execv_func_t)dlsym(RTLD_NEXT, "execv");
-
-	new_path = path;
-	if (strncmp("/usr/bin", path, 8) == 0) {
-		snprintf(buffer, PATH_MAX, OUT "%s", path+4);
-		buffer[PATH_MAX-1] = '\0';
-		new_path = buffer;
-	}
-	
-	return orig_execv(new_path, argv);
-}
-
diff --git a/pkgs/misc/cups/drivers/canon/vfhs.c b/pkgs/misc/cups/drivers/canon/vfhs.c
new file mode 100644
index 000000000000..f5c1c4e8e37c
--- /dev/null
+++ b/pkgs/misc/cups/drivers/canon/vfhs.c
@@ -0,0 +1,172 @@
+#include <errno.h>
+#include <fcntl.h>
+#include <signal.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/ptrace.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <sys/user.h>
+#include <unistd.h>
+#include <stdbool.h>
+
+#define TRY(thing) do { if ((thing) < 0) { fprintf(stderr, #thing ": %s (%d)\n", strerror(errno), errno); return 1; } } while (0)
+
+static int syscall_start(const pid_t child, struct user_regs_struct *regs) {
+	long sc = regs->orig_eax;
+	const long *const regn = (void*)regs;
+
+	// which of this syscall's args is a path? (return if none)
+	int regi;
+	switch (sc) {
+	case SYS_open:
+	case SYS_stat64:
+	case SYS_stat:
+	case SYS_lstat64:
+	case SYS_lstat:
+	case SYS_execve:
+		regi = 0;
+		break;
+	case SYS_openat:
+	case SYS_access:
+		regi = 1;
+		break;
+	default: return 0;
+	}
+
+	// strcpy the path from tracee's address space
+	char buf[129*4]; // XXX: arbitrary limit
+	long ppath = regn[regi];
+	long offs = ppath & 0x3;
+	ppath &= ~0x3;
+	long *bufn = (long*)&buf;
+	long mask = (long)-1 >> (offs * 8);
+	for (int i=0; i<128; i++) {
+		errno = 0;
+		long datum = ptrace(PTRACE_PEEKDATA, child, ppath + 4 * i, 0);
+		TRY( errno );
+		bufn[i] = datum;
+		bufn[i+1] = 0;
+		long d0 = mask | datum;
+		mask = 0;
+		if (!((d0 & 0xff) && (d0 & 0xff00) && (d0 & 0xff0000) && (d0 & 0xff000000)))
+			break;
+	}
+	const char *const path = &buf[offs];
+
+	// rewrite the path (or return if no change)
+	char subst[129*4]; // XXX: arbitrary limit
+	if (!strncmp(path, "/usr/share/", 11) || !strncmp(path, "/usr/bin/", 9)) {
+		strcpy(subst, OUT);
+		int subst_len = strlen(OUT);
+		strcpy(subst+subst_len, path+4); // XXX: buffer overflow
+	} else if (!strncmp(path, "/usr/lib/", 9)) {
+		strcpy(subst, OUT "/lib32");
+		int subst_len = strlen(OUT "/lib32");
+		strcpy(subst+subst_len, path+8); // XXX: buffer overflow
+	} else {
+		return 0;
+	}
+	// XXX: should ensure buffer is word-aligned...
+	const long *substn = (long*)subst;
+
+	// blit rewritten path into tracee's unused stack space; replace syscall arg to point to it
+	int i = strlen(subst) / 4 + 1;
+	long pbuf = regs->esp - (4 * i);
+	for (; i>0; i--) {
+		TRY( ptrace(PTRACE_POKEDATA, child, pbuf + 4 * (i - 1), substn[(i - 1)]) );
+	}
+	TRY( ptrace(PTRACE_POKEUSER, child, 4 * regi, pbuf) );
+	return 0;
+}
+
+struct child_state {
+	pid_t pid;
+	bool in_syscall;
+};
+
+static int tracer_main(pid_t init_pid) {
+	int status;
+
+	struct child_state tracee[16];
+	tracee[0].pid = init_pid;
+	tracee[0].in_syscall = true;
+	int tracees = 1;
+
+	TRY( ptrace(PTRACE_SEIZE, init_pid, 0, 0
+				| PTRACE_O_TRACECLONE | PTRACE_O_TRACEFORK | PTRACE_O_TRACEVFORK
+				| PTRACE_O_TRACEEXEC
+				| PTRACE_O_TRACESYSGOOD
+				) );
+
+	// wake the child from its self-delivered SIGSTOP
+	// - wait for the stop
+	TRY( waitpid(init_pid, &status, WUNTRACED) );
+	// - resume
+	TRY( ptrace(PTRACE_CONT, init_pid, 0, 0) );
+
+	for (;;) {
+		pid_t child = waitpid(-1, &status, WUNTRACED);
+		TRY( child );
+		int c = -1;
+		for (int i=0; i<tracees; i++) {
+			if (child == tracee[i].pid) {
+				c = i;
+				break;
+			}
+		}
+		TRY( c );
+		long sig = 0;
+		if (WIFEXITED(status)) {
+			int child_code = WEXITSTATUS(status);
+			//return child_code; // FIXME
+			tracee[c] = tracee[--tracees];
+			if (!tracees) return 0;
+			continue;
+		} else if ((status >> 8 == (SIGTRAP | PTRACE_EVENT_FORK<<8))
+			|| (status >> 8 == (SIGTRAP | PTRACE_EVENT_CLONE<<8))
+			|| (status >> 8 == (SIGTRAP | PTRACE_EVENT_VFORK<<8))) {
+			unsigned long pid;
+			TRY( ptrace(PTRACE_GETEVENTMSG, child, 0, &pid) );
+			int c = tracees++;
+			TRY( 16 - tracees );
+			tracee[c].pid = pid;
+			tracee[c].in_syscall = false;
+		} else if (WIFSTOPPED(status)) {
+			if (WSTOPSIG(status) == (SIGTRAP | 0x80)) {
+				struct user_regs_struct regs;
+				TRY( ptrace(PTRACE_GETREGS, child, 0, &regs) );
+				if (!tracee[c].in_syscall) {
+					TRY( syscall_start(child, &regs) );
+				}
+				tracee[c].in_syscall = !tracee[c].in_syscall;
+			} else {
+				sig = WSTOPSIG(status);
+				// XXX: shouldn't set sig if it's actually a group-stop?
+			}
+		}
+		TRY( ptrace(PTRACE_SYSCALL, child, 0, sig) );
+	}
+	return 0;
+}
+
+int main(int argc, char *const argv[]) {
+	char *subargv[argc + 1];
+	subargv[0] = EXEC;
+	for (int i=1; i<argc + 1; i++) {
+		subargv[i] = argv[i];
+	}
+	pid_t child = fork();
+	TRY( child );
+	if (child == 0) {
+		// stop until tracer is ready
+		raise(SIGSTOP);
+		execv(EXEC, subargv);
+		// no return unless fail
+		fprintf(stderr, "%s: failed to exec: %s\n", EXEC, strerror(errno));
+		return 1;
+	} else {
+		return tracer_main(child);
+	}
+}
