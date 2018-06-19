From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stage-1: Query primary console from kernel
Date: Tue, 19 Jun 2018 17:48:58 +0000
Message-ID: <42255.patch.69e347ccb76a@nixpkgs.nixlore.dev>
In-Reply-To: <42255@nixpkgs.nixlore.dev>
References: <42255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42255/commits/69e347ccb76a56c6c616aa9100059f5fa6cc766f
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do this instead of parsing the kernel command line as the default
console might not be the virtual console, e.g. on platforms using Device
Tree can indicate a preferred serial console with the
/chosen/stdout-path property.

This matches what dracut and Debian's initramfs-tools is doing.
---
 nixos/modules/system/boot/stage-1-init.sh | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index de8451bbe31b..d19c43255f8c 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -1,7 +1,6 @@
 #! @shell@
 
 targetRoot=/mnt-root
-console=tty1
 
 extraUtils="@extraUtils@"
 export LD_LIBRARY_PATH=@extraUtils@/lib
@@ -24,6 +23,15 @@ fail() {
 
     @preFailCommands@
 
+    # Figure out a console device to use for the interactive shell.
+    # Plain /dev/console isn't good because terminal size queries don't work (useful for e.g. less).
+    # Same approach is taken by Debian's initramfs-tools and dracut.
+    console=$(cat /proc/consoles | head -n1 | cut -d' ' -f1)
+    if [ "$console" = tty0 ] || [ -z "$console" ]; then
+        # tty0 is a pseudo-console representing the current VT, replace that with a specific VT.
+        console=tty1
+    fi
+
     # If starting stage 2 failed, allow the user to repair the problem
     # in an interactive shell.
     cat <<EOF
@@ -134,12 +142,6 @@ exec > /tmp/stage-1-init.log.fifo 2>&1
 export stage2Init=/init
 for o in $(cat /proc/cmdline); do
     case $o in
-        console=*)
-            set -- $(IFS==; echo $o)
-            params=$2
-            set -- $(IFS=,; echo $params)
-            console=$1
-            ;;
         init=*)
             set -- $(IFS==; echo $o)
             stage2Init=$2
