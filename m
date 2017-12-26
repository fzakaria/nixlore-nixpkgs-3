From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] init: create /dev/root if not done in stage 1
Date: Tue, 26 Dec 2017 09:05:52 +0000
Message-ID: <33067.patch.8a9104599208@nixpkgs.nixlore.dev>
In-Reply-To: <33067@nixpkgs.nixlore.dev>
References: <33067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33067/commits/8a91045992088f219dca304fb9261ac08f27b824
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nixops-libvirt with a host kernel via the command line

      cmdline="root=/dev/sda1 earlycon=ttyS0 console=ttyS0
      init=/nix/var/nix/profiles/system/init boot.debug=1 boot.consoleLogLevel=1 ";
      kernel="/host/kernel/arch/x86_64/boot/bzImage";

/proc/cmdline can't be read in stage 1 and thus /dev/root doesn't exist
which makes `nixops deploy` fail with

==========
client> copying closure...
server> copying closure...
e> closures copied successfully
client> updating GRUB 2 menu...
client> Failed to get blkid info for / on /dev/root at /nix/store/s54azprbp2ic2zpb7df2kb2pafmcrsdi-install-grub.pl line 185.
client> error: Traceback (most recent call last):
  File "/home/teto/nixops/nixops/deployment.py", line 705, in worker
    raise Exception("unable to activate new configuration")
Exception: unable to activate new configuration
==========

Solves
https://github.com/NixOS/nixpkgs/issues/32406
https://github.com/NixOS/nixops/issues/795
---
 nixos/modules/system/boot/stage-2-init.sh | 42 +++++++++++++++--------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 46aed44bf10f..037f1df9af09 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -5,20 +5,6 @@ systemConfig=@systemConfig@
 export HOME=/root PATH="@path@"
 
 
-# Process the kernel command line.
-for o in $(</proc/cmdline); do
-    case $o in
-        boot.debugtrace)
-            # Show each command.
-            set -x
-            ;;
-        resume=*)
-            set -- $(IFS==; echo $o)
-            resumeDevice=$2
-            ;;
-    esac
-done
-
 
 # Print a greeting.
 echo
@@ -49,6 +35,34 @@ if [ ! -e /proc/1 ]; then
     source @earlyMountScript@
 fi
 
+# Process the kernel command line.
+for o in $(</proc/cmdline); do
+    case $o in
+        boot.debugtrace)
+            # Show each command.
+            set -x
+            ;;
+        resume=*)
+            set -- $(IFS==; echo $o)
+            resumeDevice=$2
+            ;;
+        root=*)
+            # If a root device is specified on the kernel command
+            # line, make it available through the symlink /dev/root.
+            # Recognise LABEL= and UUID= to support UNetbootin.
+            set -- $(IFS==; echo $o)
+            if [ $2 = "LABEL" ]; then
+                root="/dev/disk/by-label/$3"
+            elif [ $2 = "UUID" ]; then
+                root="/dev/disk/by-uuid/$3"
+            else
+                root=$2
+            fi
+            ln -s "$root" /dev/root
+            ;;
+    esac
+done
+
 
 echo "booting system configuration $systemConfig" > /dev/kmsg
 
