From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] Extract udev rules from fc-manage
Date: Tue, 26 Apr 2016 09:01:48 +0000
Message-ID: <14995.patch.edd2598d0743@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/edd2598d0743bf8f4fffb8f6dfc04f7a50ef85fc
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new package fc-udev contains our custom udev rules for GRUB
configuration. It is used only on the FCIO platform, while fc-manage is
used on all platforms.

Also remove fc-agent package. We won't use this code basis as a whole in
NixOS.

Re #20505
---
 .../infrastructure/fcio/default.nix           |  4 ++
 nixos/modules/flyingcircus/manage/default.nix |  8 ---
 .../modules/flyingcircus/manage/fcmanage.nix  | 12 -----
 .../manage/src/disk-alias.udev.rule           |  1 -
 .../manage/src/fc-get-disk-alias.py           | 50 -------------------
 .../modules/flyingcircus/packages/default.nix |  2 +-
 .../flyingcircus/packages/fc-udev/default.nix | 18 +++++++
 .../packages/fc-udev/src/fc-disk-alias.rules  |  1 +
 .../packages/fc-udev/src/fc-disk-alias.sh     | 23 +++++++++
 .../modules/flyingcircus/packages/fcagent.nix | 36 -------------
 .../modules/flyingcircus/platform/default.nix |  1 -
 11 files changed, 47 insertions(+), 109 deletions(-)
 delete mode 100644 nixos/modules/flyingcircus/manage/src/disk-alias.udev.rule
 delete mode 100644 nixos/modules/flyingcircus/manage/src/fc-get-disk-alias.py
 create mode 100644 nixos/modules/flyingcircus/packages/fc-udev/default.nix
 create mode 100644 nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.rules
 create mode 100755 nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.sh
 delete mode 100644 nixos/modules/flyingcircus/packages/fcagent.nix

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 7d06449a7ba3..d12067e864d3 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -52,6 +52,10 @@ in
     "systemd.journald.forward_to_console=yes"
     "nosetmode"
     ];
+
+  # installs /dev/disk/device-by-alias/*
+  services.udev.packages = [ pkgs.fc-udev ];
+
   # Changing this can be nasty: grub is reconfigured before any configuration
   # is activated. This means we currently have to make sure that device exists
   # when switching the configuration to it.
diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index 979e23d6c045..e0533770fb5a 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -46,14 +46,6 @@ in {
         pkgs.fcmanage
       ];
 
-      services.udev.packages = [
-        pkgs.fcmanage
-      ];
-
-      services.udev.path = [
-        pkgs.fcmanage
-      ];
-
       systemd.services.fc-manage = {
         description = "Flying Circus Management Task";
         restartIfChanged = false;
diff --git a/nixos/modules/flyingcircus/manage/fcmanage.nix b/nixos/modules/flyingcircus/manage/fcmanage.nix
index d1fc434c7225..6f8306cd8aec 100644
--- a/nixos/modules/flyingcircus/manage/fcmanage.nix
+++ b/nixos/modules/flyingcircus/manage/fcmanage.nix
@@ -33,18 +33,6 @@ pkgs.stdenv.mkDerivation {
     __EOF__
     chmod +x $out/bin/fc-resize-root
 
-    cat <<__EOF__ > $out/bin/fc-get-disk-alias
-    #!${pkgs.stdenv.shell}
-    # The current system reference is bad because I wasn't able tof figure out
-    # retrieving the path of all all dependencies (and theirs).
-    PATH=${pkgs.utillinux}/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin
-    ${pkgs.python3}/bin/python3 $out/fc-get-disk-alias.py "\$@"
-    __EOF__
-    chmod +x $out/bin/fc-get-disk-alias
-
-    mkdir -p $out/etc/udev/rules.d
-    echo "SUBSYSTEM==\"block\", PROGRAM=\"$out/bin/fc-get-disk-alias %k\", SYMLINK+=\"%c\"" > $out/etc/udev/rules.d/10-fc-disk-alias.rules
-
     cat <<__EOF__ > $out/bin/fc-monitor
     #!${pkgs.stdenv.shell}
     # The current system reference is bad because I wasn't able tof figure out
diff --git a/nixos/modules/flyingcircus/manage/src/disk-alias.udev.rule b/nixos/modules/flyingcircus/manage/src/disk-alias.udev.rule
deleted file mode 100644
index 6f05ee364c8b..000000000000
--- a/nixos/modules/flyingcircus/manage/src/disk-alias.udev.rule
+++ /dev/null
@@ -1 +0,0 @@
-SUBSYSTEM=="block", PROGRAM="fc-get-disk-alias %k", SYMLINK+="%c"
diff --git a/nixos/modules/flyingcircus/manage/src/fc-get-disk-alias.py b/nixos/modules/flyingcircus/manage/src/fc-get-disk-alias.py
deleted file mode 100644
index a81ee817c29f..000000000000
--- a/nixos/modules/flyingcircus/manage/src/fc-get-disk-alias.py
+++ /dev/null
@@ -1,50 +0,0 @@
-"""Retrieve an alias for a disk device (not a partition).
-
-This detects the typical Flying Circus disk roles: root, tmp, and swap.
-
-Provides an alias for udev to link to, resulting in e.g.
-/dev/disk/device-by-alias/root
-
-"""
-import sys
-import subprocess
-import os.path
-import re
-
-if len(sys.argv) != 2:
-    sys.exit()
-
-kernel_name = sys.argv[1]
-
-if not re.fullmatch('[a-z]+', kernel_name):
-    sys.exit()
-
-device_path = '/dev/{}'.format(kernel_name)
-if not os.path.exists(device_path):
-    sys.exit()
-
-
-def check_root(line):
-    if 'MOUNTPOINT="/"' in line:
-        return 'root'
-
-
-def check_tmp(line):
-    if 'MOUNTPOINT="/tmp"' in line:
-        return 'tmp'
-
-
-def check_swap(line):
-    if 'MOUNTPOINT="[SWAP]"' in line:
-        return 'swap'
-
-
-diskinfo = subprocess.check_output(
-    ['lsblk', '-pP', device_path]).decode('ascii')
-
-for line in diskinfo.splitlines():
-    for candidate in [check_root, check_tmp, check_swap]:
-        alias = candidate(line)
-        if alias:
-            print('disk/device-by-alias/{}'.format(alias))
-            sys.exit()
diff --git a/nixos/modules/flyingcircus/packages/default.nix b/nixos/modules/flyingcircus/packages/default.nix
index f4c5d53e3169..44081df1eeac 100644
--- a/nixos/modules/flyingcircus/packages/default.nix
+++ b/nixos/modules/flyingcircus/packages/default.nix
@@ -5,8 +5,8 @@
 
     boost159 = pkgs.callPackage ./boost-1.59.nix { };
 
-    fcagent = pkgs.callPackage ./fcagent.nix { };
     nagiosplugin = pkgs.callPackage ./nagiosplugin.nix { };
+    fc-udev = pkgs.callPackage ./fc-udev { };
 
     percona = pkgs.callPackage ./percona.nix { boost = boost159; };
     qemu = pkgs.callPackage ./qemu-2.5.nix {
diff --git a/nixos/modules/flyingcircus/packages/fc-udev/default.nix b/nixos/modules/flyingcircus/packages/fc-udev/default.nix
new file mode 100644
index 000000000000..cf02e26f897f
--- /dev/null
+++ b/nixos/modules/flyingcircus/packages/fc-udev/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, pkgs, ... }:
+
+let
+  rulesTarget = "lib/udev/rules.d/50-fc-disk-alias.rules";
+
+in
+stdenv.mkDerivation {
+  name = "fc-udev";
+  src = ./src;
+  propagatedBuildInputs = [ pkgs.utillinux ];
+  installPhase = ''
+    install -D -m 0755 fc-disk-alias.sh "$out/bin/fc-disk-alias"
+    install -D fc-disk-alias.rules "$out/${rulesTarget}"
+  '';
+  postFixup = ''
+    substituteInPlace "$out/${rulesTarget}" --subst-var out
+  '';
+}
diff --git a/nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.rules b/nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.rules
new file mode 100644
index 000000000000..2fd579735c72
--- /dev/null
+++ b/nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.rules
@@ -0,0 +1 @@
+SUBSYSTEM=="block", PROGRAM="@out@/bin/fc-disk-alias %k", SYMLINK+="%c"
diff --git a/nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.sh b/nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.sh
new file mode 100755
index 000000000000..17b9053e3f82
--- /dev/null
+++ b/nixos/modules/flyingcircus/packages/fc-udev/src/fc-disk-alias.sh
@@ -0,0 +1,23 @@
+#!/bin/bash
+# Udev helper to create aliases for whole-disk block devices (e.g.,
+# /dev/disk/device-by-alias/root -> /dev/sda). We need this to point GRUB to the
+# device where the root partition resides.
+set -e
+
+kernel_dev="${1?no kernel device name given}"
+device="/dev/${kernel_dev}"
+p="disk/device-by-alias"
+
+lsblk -pP $device | while read line; do
+    case $line in
+        *MOUNTPOINT=\"/\"*)
+            echo "${p}/root"
+            exit;;
+        *MOUNTPOINT=\"/tmp\"*)
+            echo "${p}/tmp"
+            exit;;
+        *MOUNTPOINT=\"\[SWAP\]\"*)
+            echo "${p}/swap"
+            exit;;
+    esac
+done
diff --git a/nixos/modules/flyingcircus/packages/fcagent.nix b/nixos/modules/flyingcircus/packages/fcagent.nix
deleted file mode 100644
index b822d5008f1f..000000000000
--- a/nixos/modules/flyingcircus/packages/fcagent.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ pkgs, fetchurl, lib, pythonPackages, ...}:
-
-pythonPackages.buildPythonPackage rec {
-
-  name = "fc.agent-${version}";
-  version = "1.7.8";
-
-  buildInputs = with pythonPackages; [
-  ];
-
-  propagatedBuildInputs = with pythonPackages; [
-    configobj
-    iso8601
-    ldap
-    netaddr
-    pkgs.nagiosplugin
-    pytest
-    pytz
-    pyyaml
-    requests2
-    shortuuid
-    six
-  ];
-
-  src = fetchurl {
-    url = "https://pypi.python.org/packages/source/f/fc.agent/fc.agent-${version}.tar.gz";
-    md5 = "3960a74a6d38097eb03a25c226959d21";
-  };
-
-  meta = {
-    description = "Local configuration utilities and helper APIs for flyingcircus.io system configuration.";
-    homepage = http://bitbucket.org/flyingcircus/fc.agent;
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.zagy ];
-  };
-}
diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 55d24aafeea8..87342f03a7f5 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -159,7 +159,6 @@ in
         cyrus_sasl
         db
         dstat
-        fcagent
         gcc
         git
         libxml2
