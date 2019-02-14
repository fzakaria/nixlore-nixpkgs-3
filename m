From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Allow for interpreter to be truncated
Date: Thu, 14 Feb 2019 13:16:43 +0000
Message-ID: <55763.patch.5821795b7797@nixpkgs.nixlore.dev>
In-Reply-To: <55763@nixpkgs.nixlore.dev>
References: <55763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55763/commits/5821795b7797f6a44e6e029966509fd294323f5a
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

via https://lore.kernel.org/lkml/20190214012754.GA17326@beast/T/#u
see https://github.com/NixOS/nixpkgs/issues/53672 for additional information
---
 .../linux/kernel/interpreter-trunc.patch      | 82 +++++++++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix     |  5 ++
 pkgs/top-level/all-packages.nix               | 54 ++++++------
 3 files changed, 117 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/interpreter-trunc.patch

diff --git a/pkgs/os-specific/linux/kernel/interpreter-trunc.patch b/pkgs/os-specific/linux/kernel/interpreter-trunc.patch
new file mode 100644
index 000000000000..6e75985ad794
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/interpreter-trunc.patch
@@ -0,0 +1,82 @@
+Reported-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
+Fixes: 8099b047ecc4 ("exec: load_script: don't blindly truncate shebang string")
+Signed-off-by: Kees Cook <keescook@chromium.org>
+---
+ fs/binfmt_script.c | 37 +++++++++++++++++++++++++++++++------
+ 1 file changed, 31 insertions(+), 6 deletions(-)
+
+diff --git a/fs/binfmt_script.c b/fs/binfmt_script.c
+index d0078cbb718b..3db23528bb85 100644
+--- a/fs/binfmt_script.c
++++ b/fs/binfmt_script.c
+@@ -20,6 +20,7 @@ static int load_script(struct linux_binprm *bprm)
+ 	char *cp;
+ 	struct file *file;
+ 	int retval;
++	bool truncated = false, end_of_interp = false;
+
+ 	if ((bprm->buf[0] != '#') || (bprm->buf[1] != '!'))
+ 		return -ENOEXEC;
+@@ -42,32 +43,56 @@ static int load_script(struct linux_binprm *bprm)
+ 	fput(bprm->file);
+ 	bprm->file = NULL;
+
++	/*
++	 * Truncating interpreter arguments is okay: the interpreter
++	 * can re-read the script to parse them on its own. Truncating
++	 * the interpreter path itself, though, is bad. Note truncation
++	 * here, and check for either newline or start of arguments
++	 * below.
++	 */
+ 	for (cp = bprm->buf+2;; cp++) {
+-		if (cp >= bprm->buf + BINPRM_BUF_SIZE)
+-			return -ENOEXEC;
+-		if (!*cp || (*cp == '\n'))
++		if (cp == bprm->buf + BINPRM_BUF_SIZE - 1) {
++			truncated = true;
+ 			break;
++		}
++		if (!*cp || (*cp == '\n')) {
++			end_of_interp = true;
++			break;
++		}
+ 	}
+ 	*cp = '\0';
+
++	/* Truncate trailing whitespace */
+ 	while (cp > bprm->buf) {
+ 		cp--;
+-		if ((*cp == ' ') || (*cp == '\t'))
++		if ((*cp == ' ') || (*cp == '\t')) {
++			end_of_interp = true;
+ 			*cp = '\0';
+-		else
++		} else
+ 			break;
+ 	}
++	/* Skip leading whitespace */
+ 	for (cp = bprm->buf+2; (*cp == ' ') || (*cp == '\t'); cp++);
+ 	if (*cp == '\0')
+ 		return -ENOEXEC; /* No interpreter name found */
+ 	i_name = cp;
+ 	i_arg = NULL;
++	/*
++	 * Skip until end of string or finding whitespace which
++	 * signals the start of interpreter arguments.
++	 */
+ 	for ( ; *cp && (*cp != ' ') && (*cp != '\t'); cp++)
+ 		/* nothing */ ;
+-	while ((*cp == ' ') || (*cp == '\t'))
++	/* Truncate and skip any whitespace in front of arguments */
++	while ((*cp == ' ') || (*cp == '\t')) {
++		end_of_interp = true;
+ 		*cp++ = '\0';
++	}
+ 	if (*cp)
+ 		i_arg = cp;
++	/* Fail exec if the name of the interpreter was cut off. */
++	if (truncated && !end_of_interp)
++		return -ENOEXEC;
+ 	/*
+ 	 * OK, we've parsed out the interpreter name and
+ 	 * (optional) argument.
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 4c338b37deca..627b2836556e 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -57,4 +57,9 @@ rec {
       sha256 = "1l8xq02rd7vakxg52xm9g4zng0ald866rpgm8kjlh88mwwyjkrwv";
     };
   };
+
+  interpreter-trunc = {
+    name = "interpreter-trunc";
+    patch = ./interpreter-trunc.patch;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b660681a6b84..8c37c79e94eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14562,55 +14562,61 @@ in
   };
 
   linux_4_9 = callPackage ../os-specific/linux/kernel/linux-4.9.nix {
-    kernelPatches =
-      [ kernelPatches.bridge_stp_helper
-        kernelPatches.cpu-cgroup-v2."4.9"
-        kernelPatches.modinst_arg_list_too_long
-      ];
+    kernelPatches = [
+      kernelPatches.bridge_stp_helper
+      kernelPatches.cpu-cgroup-v2."4.9"
+      kernelPatches.modinst_arg_list_too_long
+    ];
   };
 
   linux_4_14 = callPackage ../os-specific/linux/kernel/linux-4.14.nix {
-    kernelPatches =
-      [ kernelPatches.bridge_stp_helper
-        # See pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/README.md
-        # when adding a new linux version
-        kernelPatches.cpu-cgroup-v2."4.11"
-        kernelPatches.modinst_arg_list_too_long
-      ];
+    kernelPatches = [
+      kernelPatches.bridge_stp_helper
+      # See pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/README.md
+      # when adding a new linux version
+      kernelPatches.cpu-cgroup-v2."4.11"
+      kernelPatches.modinst_arg_list_too_long
+      kernelPatches.interpreter-trunc
+    ];
   };
 
   linux_4_19 = callPackage ../os-specific/linux/kernel/linux-4.19.nix {
-    kernelPatches =
-      [ kernelPatches.bridge_stp_helper
-        kernelPatches.modinst_arg_list_too_long
-      ];
+    kernelPatches = [
+      kernelPatches.bridge_stp_helper
+      kernelPatches.modinst_arg_list_too_long
+      kernelPatches.interpreter-trunc
+    ];
   };
 
   linux_4_20 = callPackage ../os-specific/linux/kernel/linux-4.20.nix {
-    kernelPatches =
-      [ kernelPatches.bridge_stp_helper
-        kernelPatches.modinst_arg_list_too_long
-      ];
+    kernelPatches = [
+      kernelPatches.bridge_stp_helper
+      kernelPatches.modinst_arg_list_too_long
+      kernelPatches.interpreter-trunc
+    ];
   };
 
   linux_testing = callPackage ../os-specific/linux/kernel/linux-testing.nix {
     kernelPatches = [
       kernelPatches.bridge_stp_helper
       kernelPatches.modinst_arg_list_too_long
+      kernelPatches.interpreter-trunc
     ];
   };
 
   linux_testing_bcachefs = callPackage ../os-specific/linux/kernel/linux-testing-bcachefs.nix {
-    kernelPatches =
-      [ kernelPatches.bridge_stp_helper
-        kernelPatches.modinst_arg_list_too_long
-      ];
+    kernelPatches = [
+      kernelPatches.bridge_stp_helper
+      kernelPatches.modinst_arg_list_too_long
+      kernelPatches.interpreter-trunc
+    ];
   };
 
   linux_hardkernel_4_14 = callPackage ../os-specific/linux/kernel/linux-hardkernel-4.14.nix {
     kernelPatches = [
       kernelPatches.bridge_stp_helper
       kernelPatches.modinst_arg_list_too_long
+      kernelPatches.interpreter-trunc
     ];
   };
 
