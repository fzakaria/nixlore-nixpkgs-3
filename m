From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glibc: add glibc_bash that uses bash for system() and popen()
Date: Thu, 15 Mar 2018 09:02:40 +0000
Message-ID: <37082.patch.34eff57df694@nixpkgs.nixlore.dev>
In-Reply-To: <37082@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082/commits/34eff57df694ee15113cda5b7cb9272c72e619e3
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix   |  7 +++
 .../libraries/glibc/custom-shell.patch        | 55 +++++++++++++++++++
 pkgs/development/libraries/glibc/default.nix  |  3 +-
 pkgs/top-level/all-packages.nix               |  5 ++
 4 files changed, 69 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/glibc/custom-shell.patch

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index c8e5b4562856..c8e4d2799ebd 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -4,12 +4,14 @@
 { stdenv, lib
 , buildPlatform, hostPlatform
 , buildPackages
+, substituteAll
 , fetchurl, fetchpatch ? null
 , linuxHeaders ? null
 , gd ? null, libpng ? null
 }:
 
 { name
+, shPackage ? null
 , withLinuxHeaders ? false
 , profilingLibraries ? false
 , installLocales ? false
@@ -94,6 +96,11 @@ stdenv.mkDerivation ({
         name = "fix-with-musl.patch";
         url = "https://sourceware.org/bugzilla/attachment.cgi?id=10151&action=diff&collapsed=&headers=1&format=raw";
         sha256 = "18kk534k6da5bkbsy1ivbi77iin76lsna168mfcbwv4ik5vpziq2";
+      })
+    ++ lib.optional (shPackage != null)
+      (substituteAll {
+        src = ./custom-shell.patch;
+        shell = "${shPackage}/bin/sh";
       });
 
   postPatch =
diff --git a/pkgs/development/libraries/glibc/custom-shell.patch b/pkgs/development/libraries/glibc/custom-shell.patch
new file mode 100644
index 000000000000..e3a7bf631349
--- /dev/null
+++ b/pkgs/development/libraries/glibc/custom-shell.patch
@@ -0,0 +1,55 @@
+--- a/sysdeps/generic/paths.h
++++ b/sysdeps/generic/paths.h
+@@ -38,7 +38,7 @@
+ #define	_PATH_STDPATH \
+ 	"/usr/bin:/bin:/usr/sbin:/sbin"
+ 
+-#define	_PATH_BSHELL	"/bin/sh"
++#define	_PATH_BSHELL	"@shell@"
+ #define	_PATH_CONSOLE	"/dev/console"
+ #define	_PATH_CSHELL	"/bin/csh"
+ #define	_PATH_DEVDB	"/var/run/dev.db"
+--- a/sysdeps/posix/system.c
++++ b/sysdeps/posix/system.c
+@@ -26,7 +26,7 @@
+ #include <sysdep-cancel.h>
+ 
+ 
+-#define	SHELL_PATH	"/bin/sh"	/* Path of the shell.  */
++#define	SHELL_PATH	"@shell@"	/* Path of the shell.  */
+ #define	SHELL_NAME	"sh"		/* Name to give it.  */
+ 
+ 
+--- a/sysdeps/unix/sysv/linux/paths.h
++++ b/sysdeps/unix/sysv/linux/paths.h
+@@ -38,7 +38,7 @@
+ #define	_PATH_STDPATH \
+ 	"/usr/bin:/bin:/usr/sbin:/sbin"
+ 
+-#define	_PATH_BSHELL	"/bin/sh"
++#define	_PATH_BSHELL	"@shell@"
+ #define	_PATH_CONSOLE	"/dev/console"
+ #define	_PATH_CSHELL	"/bin/csh"
+ #define	_PATH_DEVDB	"/var/run/dev.db"
+--- a/libio/oldiopopen.c
++++ b/libio/oldiopopen.c
+@@ -162,7 +162,7 @@
+       for (p = old_proc_file_chain; p; p = p->next)
+ 	_IO_close (_IO_fileno ((_IO_FILE *) p));
+ 
+-      _IO_execl ("/bin/sh", "sh", "-c", command, (char *) 0);
++      _IO_execl ("@shell@", "sh", "-c", command, (char *) 0);
+       _IO__exit (127);
+     }
+   _IO_close (child_end);
+--- a/libio/iopopen.c
++++ b/libio/iopopen.c
+@@ -191,7 +191,7 @@
+ 	    _IO_close (fd);
+ 	}
+ 
+-      _IO_execl ("/bin/sh", "sh", "-c", command, (char *) 0);
++      _IO_execl ("@shell@", "sh", "-c", command, (char *) 0);
+       _IO__exit (127);
+     }
+   _IO_close (child_end);
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 976dbcde47ff..f1283eeafb49 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -1,4 +1,5 @@
 { stdenv, callPackage
+, shPackage ? null
 , withLinuxHeaders ? true
 , installLocales ? true
 , profilingLibraries ? false
@@ -10,7 +11,7 @@ assert stdenv.cc.isGNU;
 callPackage ./common.nix { inherit stdenv; } {
     name = "glibc" + stdenv.lib.optionalString withGd "-gd";
 
-    inherit withLinuxHeaders profilingLibraries installLocales withGd;
+    inherit withLinuxHeaders profilingLibraries installLocales withGd shPackage;
 
     NIX_NO_SELF_RPATH = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5445166afd4..5a77a3aa0267 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8922,10 +8922,15 @@ with pkgs;
   glibc_2_26 = callPackage ../development/libraries/glibc {
     installLocales = config.glibc.locales or false;
   };
+  glibc_2_26_bash = callPackage ../development/libraries/glibc {
+    installLocales = config.glibc.locales or false;
+    shPackage = bash;
+  };
   glibc_2_27 = callPackage ../development/libraries/glibc/2.27.nix {
     installLocales = config.glibc.locales or false;
   };
   glibc = if hostPlatform.isRiscV then glibc_2_27 else glibc_2_26;
+  glibc_bash = glibc_2_26_bash;
 
   glibc_memusage = callPackage ../development/libraries/glibc {
     installLocales = false;
