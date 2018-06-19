From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/stage-{1,2}: Log output to secondary consoles as well
Date: Tue, 19 Jun 2018 17:48:59 +0000
Message-ID: <42255.patch.e4e54a2a0318@nixpkgs.nixlore.dev>
In-Reply-To: <42255@nixpkgs.nixlore.dev>
References: <42255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42255/commits/e4e54a2a0318a0119c64b93609afe7938b06ee79
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if you pass multiple consoles to the kernel (e.g.
'console=ttyS0 console=tty0') you only get kernel's output to the
primary console (the one specified last) until the boot is finished
and a getty is launched on the secondary consoles.

Let's explicitly write all stage-1 and stage-2 output to the secondary
consoles just as we additionally write them to kmsg.
---
 nixos/modules/system/boot/stage-1-init.sh | 30 +++++++++++--------
 nixos/modules/system/boot/stage-2-init.sh | 35 +++++++++++++++--------
 nixos/modules/system/boot/stage-2.nix     |  1 +
 3 files changed, 42 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index d19c43255f8c..8819ebb62b73 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -120,21 +120,27 @@ specialMount() {
 }
 source @earlyMountScript@
 
-# Log the script output to /dev/kmsg or /run/log/stage-1-init.log.
-mkdir -p /tmp
+# Extract the list of secondary consoles from kernel. /sys/class/tty/console/active contains a list
+# of all the active consoles, from which we filter out the primary console (the last one in the file).
+# See https://www.kernel.org/doc/Documentation/ABI/testing/sysfs-tty.
+secondaryConsoles="$(cat /sys/class/tty/console/active | sed -e 's/[^ ]*$//')"
+
+# Log the script output to either /dev/kmsg or /run/log/stage-1-init.log and to all secondary consoles.
+mkdir -p /tmp /run/log
 mkfifo /tmp/stage-1-init.log.fifo
 logOutFd=8 && logErrFd=9
 eval "exec $logOutFd>&1 $logErrFd>&2"
-if test -w /dev/kmsg; then
-    tee -i < /tmp/stage-1-init.log.fifo /proc/self/fd/"$logOutFd" | while read -r line; do
-        if test -n "$line"; then
-            echo "<7>stage-1-init: $line" > /dev/kmsg
-        fi
-    done &
-else
-    mkdir -p /run/log
-    tee -i < /tmp/stage-1-init.log.fifo /run/log/stage-1-init.log &
-fi
+tee -i < /tmp/stage-1-init.log.fifo /proc/self/fd/"$logOutFd" | while read -r line; do
+    if test -w /dev/kmsg; then
+        echo "<7>stage-1-init: $line" > /dev/kmsg
+    else
+        echo "$line" >> /run/log/stage-1-init.log
+    fi
+
+    for c in $secondaryConsoles; do
+        echo "$line" >> "/dev/$c"
+    done
+done &
 exec > /tmp/stage-1-init.log.fifo 2>&1
 
 
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index b83012dfda7e..860ec9789484 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -81,7 +81,7 @@ ln -s /proc/mounts /etc/mtab
 [ -e /proc/bus/usb ] && mount -t usbfs usbfs /proc/bus/usb # UML doesn't have USB by default
 install -m 01777 -d /tmp
 install -m 0755 -d /var/{log,lib,db} /nix/var /etc/nixos/ \
-    /run/lock /home /bin # for the /bin/sh symlink
+    /run/lock /run/log /home /bin # for the /bin/sh symlink
 
 
 # Miscellaneous boot time cleanup.
@@ -110,19 +110,30 @@ if [ -n "@useHostResolvConf@" ] && [ -e /etc/resolv.conf ]; then
     resolvconf -m 1000 -a host </etc/resolv.conf
 fi
 
-# Log the script output to /dev/kmsg or /run/log/stage-2-init.log.
+
+# Extract the list of secondary consoles from kernel. /sys/class/tty/console/active contains a list
+# of all the active consoles, from which we filter out the primary console (the last one in the file).
+# See https://www.kernel.org/doc/Documentation/ABI/testing/sysfs-tty.
+# Except don't do this inside a container, as apparently at least LXC doesn't contain them from the host.
+secondaryConsoles=""
+if [ -z "$container" ]; then
+    secondaryConsoles="$(cat /sys/class/tty/console/active | sed -e 's/[^ ]*$//')"
+fi
+
+# Log the script output to /dev/kmsg or /run/log/stage-2-init.log and to all secondary consoles.
 # Only at this point are all the necessary prerequisites ready for these commands.
 exec {logOutFd}>&1 {logErrFd}>&2
-if test -w /dev/kmsg; then
-    exec > >(tee -i /proc/self/fd/"$logOutFd" | while read -r line; do
-        if test -n "$line"; then
-            echo "<7>stage-2-init: $line" > /dev/kmsg
-        fi
-    done) 2>&1
-else
-    mkdir -p /run/log
-    exec > >(tee -i /run/log/stage-2-init.log) 2>&1
-fi
+exec > >(tee -i /proc/self/fd/"$logOutFd" | while read -r line; do
+    if test -w /dev/kmsg; then
+        echo "<7>stage-2-init: $line" > /dev/kmsg
+    else
+        echo "$line" >> /run/log/stage-2-init.log
+    fi
+
+    for c in $secondaryConsoles; do
+        echo "$line" >> "/dev/$c"
+    done
+done) 2>&1
 
 
 # Run the script that performs all configuration activation that does
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 78afbd8dbc12..a2b47bcae2c8 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -17,6 +17,7 @@ let
     inherit (config.system.build) earlyMountScript;
     path = lib.makeBinPath [
       pkgs.coreutils
+      pkgs.gnused
       pkgs.utillinux
       pkgs.openresolv
     ];
