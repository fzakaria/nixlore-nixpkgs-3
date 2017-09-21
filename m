From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] All the services we need are managed by runit now, the port forwarder seemed not necessary.
Date: Thu, 21 Sep 2017 06:10:32 +0000
Message-ID: <29628.patch.44f5d8e37711@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/44f5d8e377112f63d45d9a3d8a5712a80903518a
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vm/linuxkit-builder/default.nix             | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index 1f68f5bddb46..7b9fa3241ffe 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -197,16 +197,18 @@ stage2Init = let
       paths = [
         (writeRunitForegroundService "acpid" ''
           #!/bin/sh
-          echo "OK Let's go acpid"
           exec ${pkgsLinux.busybox}/bin/acpid -f
         '')
 
         (writeRunitForegroundService "sshd" ''
           #!/bin/sh
-          echo "OK Let's go sshd"
           exec ${pkgsLinux.openssh}/bin/sshd -D -e -f ${sshdConfig}
         '')
 
+        (writeRunitForegroundService "vpnkit-forwarder" ''
+          #!/bin/sh
+          exec ${pkgsLinux.go-vpnkit}/bin/vpnkit-forwarder
+        '')
       ];
     };
   in writeScript "vm-run-stage2" ''
@@ -260,14 +262,6 @@ stage2Init = let
     cat ${script_poweroff} > /etc/acpi/PWRF/00000080
     chmod +x /etc/acpi/PWRF/00000080
 
-
-    ${pkgsLinux.go-vpnkit}/bin/vpnkit-forwarder &
-    ${pkgsLinux.go-vpnkit}/bin/vpnkit-expose-port \
-      -i \
-      -host-ip 127.0.0.1 -host-port ${hostPort} \
-      -container-ip 192.168.65.2 -container-port 22 \
-      -no-local-ip &
-
     mkdir -p /dev/input /etc/acpi/PWRF /var/log
     mknod /dev/input/event0 c 13 64
     cat ${script_poweroff_f} > /etc/acpi/PWRF/00000080
@@ -279,8 +273,7 @@ stage2Init = let
     echo -en '\033[0m'
 
     rm -rf /etc/runit
-    cp -r ${runit_targets} /etc/runit
-    cat /etc/runit/*
+    cp -r ${runit_targets} /etc/runit/
 
     exec ${pkgsLinux.runit}/bin/runit
   '';
