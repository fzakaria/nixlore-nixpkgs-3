From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] Revert "Move the creation of files from in-line cat/EOF with external files"
Date: Thu, 21 Sep 2017 06:10:26 +0000
Message-ID: <29628.patch.564ef759bade@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/564ef759bade612587ed413d0848fe82e7972ae1
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8701dcb13b7f0625d185689323e5394cc258da95.
---
 .../vm/linuxkit-builder/default.nix           | 113 +++++++-----------
 1 file changed, 41 insertions(+), 72 deletions(-)

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index 79163907c0bc..d0a51ed46b2c 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -73,10 +73,10 @@ let
 
     mkdir /fs
 
-    if ! mount /dev/${hd} /fs 2>/dev/null; then
+    mount /dev/${hd} /fs 2>/dev/null || {
       ${pkgsLinux.e2fsprogs}/bin/mkfs.ext4 -q /dev/${hd}
       mount /dev/${hd} /fs
-    fi
+    } || true
 
     mkdir -p /fs/dev
     mount -o bind /dev /fs/dev
@@ -111,54 +111,8 @@ let
     PasswordAuthentication no
     ChallengeResponseAuthentication no
   '';
-stage2Init = let
-    script_modprobe = writeScript "modeprobe" ''
-      #! /bin/sh
-      export MODULE_DIR=${pkgsLinux.linux}/lib/modules/
-      exec ${pkgsLinux.kmod}/bin/modprobe "$@"
-    '';
-
-    file_passwd = writeText "passwd" ''
-      root:x:0:0:System administrator:/root:${pkgsLinux.bash}/bin/bash
-      sshd:x:1:65534:SSH privilege separation user:/var/empty:${pkgsLinux.shadow}/bin/nologin
-      nixbld1:x:30001:30000:Nix build user 1:/var/empty:${pkgsLinux.shadow}/bin/nologin
-    '';
-
-    file_group = writeText "group" ''
-      nixbld:x:30000:nixbld1
-    '';
-
-    file_bashrc = writeText "bashrc" ''
-      export PATH="${vmToolsLinux.initrdUtils}/bin:${pkgsLinux.nix}/bin"
-      export NIX_SSL_CERT_FILE='${pkgsLinux.cacert}/etc/ssl/certs/ca-bundle.crt'
-    '';
-
-    script_poweroff = writeText "poweroff" ''
-      #!/bin/sh
-      poweroff
-    '';
-
-    script_poweroff_f = writeText "poweroff" ''
-      #!/bin/sh
-      poweroff -f
-    '';
-
-    file_instructions = writeText "instructions" ''
-      ======================================================================
-      Remote builder has started.
-
-      If this is a fresh VM you need to run the following on the host:
-          sudo ~/.nixpkgs/linuxkit-builder/root-init.sh
-
-      Then you can use the following to build x86_64-linux derivations:
-          sudo $(cat ~/.nixpkgs/linuxkit-builder/env) nix-build
-
-      Exit this VM by running:
-          kill $(cat ~/.nixpkgs/linuxkit-builder/nix-state/hyperkit.pid)
-      ======================================================================
-    '';
-  in writeScript "vm-run-stage2" ''
-    #! ${pkgsLinux.bash}/bin/bash -eux
+  stage2Init = writeScript "vm-run-stage2" ''
+    #! ${pkgsLinux.bash}/bin/bash
 
     export NIX_STORE=${storeDir}
     export NIX_BUILD_TOP=/tmp
@@ -169,26 +123,22 @@ stage2Init = let
     ${pkgsLinux.coreutils}/bin/ln -fs ${pkgsLinux.bash}/bin/sh /bin/sh
 
     # # Set up automatic kernel module loading.
-    ${pkgsLinux.coreutils}/bin/cat ${script_modprobe} > /run/modprobe
+    export MODULE_DIR=${pkgsLinux.linux}/lib/modules/
+    ${pkgsLinux.coreutils}/bin/cat <<EOF > /run/modprobe
+    #! /bin/sh
+    export MODULE_DIR=$MODULE_DIR
+    exec ${pkgsLinux.kmod}/bin/modprobe "\$@"
+    EOF
     ${pkgsLinux.coreutils}/bin/chmod 755 /run/modprobe
     echo /run/modprobe > /proc/sys/kernel/modprobe
-    /run/modprobe virtio_net
-
-    echo "Existing passwd:"
-    cat /etc/passwd
-    echo "---overwriting---"
-
-    cat ${file_passwd} > /etc/passwd
+    ${pkgsLinux.kmod}/bin/modprobe virtio_net
 
-    echo "Existing group:"
-    cat /etc/group
-    echo "---overwriting---"
+    echo "root:x:0:0:System administrator:/root:${pkgsLinux.bash}/bin/bash" >> /etc/passwd
+    echo "sshd:x:1:65534:SSH privilege separation user:/var/empty:${pkgsLinux.shadow}/bin/nologin" >> /etc/passwd
+    echo "nixbld1:x:30001:30000:Nix build user 1:/var/empty:${pkgsLinux.shadow}/bin/nologin" >> /etc/passwd
+    echo "nixbld:x:30000:nixbld1" >> /etc/group
 
-    cat ${file_group} > /etc/group
-
-    mkdir -p /etc/ssh /root/.ssh /var/db /var/empty
-    cat ${file_bashrc} > /root/.bashrc
-    . /root/.bashrc
+    export PATH="${vmToolsLinux.initrdUtils}/bin:${pkgsLinux.nix}/bin"
 
     if [ -f /nix-path-registration ]; then
       cat /nix-path-registration | nix-store --load-db
@@ -196,6 +146,8 @@ stage2Init = let
     fi
 
     ln -s /dev/pts/ptmx /dev/ptmx
+    mkdir -p /etc/ssh /root/.ssh /var/db /var/empty
+
     ln -s /proc/self/fd/0 /dev/stdin
 
     ifconfig eth0 ${containerIp}
@@ -203,7 +155,9 @@ stage2Init = let
     echo 'nameserver 192.168.65.1' > /etc/resolv.conf
 
     ${pkgsLinux.openssh}/bin/ssh-keygen -A
-
+    echo -n > /root/.bashrc
+    echo "export PATH=$PATH" >> /root/.bashrc
+    echo "export NIX_SSL_CERT_FILE='${pkgsLinux.cacert}/etc/ssl/certs/ca-bundle.crt'" >> /root/.bashrc
     cp ${authorizedKeys} /root/.ssh/authorized_keys
     chmod 0644 /root/.ssh/authorized_keys
 
@@ -211,9 +165,11 @@ stage2Init = let
     mount -v -t 9p -o trans=virtio,dfltuid=1001,dfltgid=50,version=9p2000 port /port
 
     mkdir -p /etc/acpi/PWRF /etc/acpi/events
-    cat ${script_poweroff} > /etc/acpi/PWRF/00000080
+    cat >/etc/acpi/PWRF/00000080 <<EOF
+    #!/bin/sh
+    poweroff
+    EOF
     chmod +x "$pkgdir"/etc/acpi/PWRF/00000080
-
     # ${pkgsLinux.acpid}/bin/acpid -d
 
     ${pkgsLinux.openssh}/bin/sshd -e -f ${sshdConfig}
@@ -227,12 +183,25 @@ stage2Init = let
 
     mkdir -p /dev/input /etc/acpi/PWRF /var/log
     mknod /dev/input/event0 c 13 64
-    cat ${script_poweroff_f} > /etc/acpi/PWRF/00000080
+    cat <<EOF > /etc/acpi/PWRF/00000080
+    #!/bin/sh
+    poweroff -f
+    EOF
     chmod +x /etc/acpi/PWRF/00000080
 
     echo
-    echo -e '\033[91;47m'
-    cat ${file_instructions}
+    echo -e '\033[91;47m======================================================================'
+    echo 'Remote builder has started.'
+    echo
+    echo 'If this is a fresh VM you need to run the following on the host:'
+    echo '    sudo ~/.nixpkgs/linuxkit-builder/root-init.sh'
+    echo
+    echo 'Then you can use the following to build x86_64-linux derivations:'
+    echo '    sudo $(cat ~/.nixpkgs/linuxkit-builder/env) nix-build'
+    echo
+    echo 'Exit this VM by running:'
+    echo '    kill $(cat ~/.nixpkgs/linuxkit-builder/nix-state/hyperkit.pid)'
+    echo '======================================================================'
     echo -en '\033[0m'
 
     exec ${pkgsLinux.busybox}/bin/acpid -f
