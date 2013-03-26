From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] nvidia-x11: Fix build on kernels after the UAPI split
Date: Tue, 26 Mar 2013 01:51:30 +0000
Message-ID: <412.patch.a0a138b1ed84@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412/commits/a0a138b1ed84344cf8fbfb5b5dc536818c3fa468
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @edolstra for pointing it out

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 .../linux/nvidia-x11/conftest-find-kernel-config.sh  | 12 ++++++++++++
 pkgs/os-specific/linux/nvidia-x11/default.nix        |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/conftest-find-kernel-config.sh

diff --git a/pkgs/os-specific/linux/nvidia-x11/conftest-find-kernel-config.sh b/pkgs/os-specific/linux/nvidia-x11/conftest-find-kernel-config.sh
new file mode 100644
index 000000000000..81a5ab95415f
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/conftest-find-kernel-config.sh
@@ -0,0 +1,12 @@
+diff -Naur NVIDIA-Linux-x86_64-310.32-no-compat32-orig/kernel/conftest.sh NVIDIA-Linux-x86_64-310.32-no-compat32/kernel/conftest.sh
+--- NVIDIA-Linux-x86_64-310.32-no-compat32-orig/kernel/conftest.sh	2013-01-14 17:41:17.000000000 -0500
++++ NVIDIA-Linux-x86_64-310.32-no-compat32/kernel/conftest.sh	2013-03-26 11:24:05.902803670 -0400
+@@ -1690,7 +1690,7 @@
+             rm -f conftest.h
+         else
+             MAKEFILE=$HEADERS/../Makefile
+-            CONFIG=$HEADERS/../.config
++            CONFIG=$OUTPUT/.config
+ 
+             if [ -f $MAKEFILE -a -f $CONFIG ]; then
+                 #
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 29a23e300afb..f392945cbd84 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
 
   builder = ./builder.sh;
 
-  patches = [ ./version-test.patch ];
+  patches = [ ./conftest-find-kernel-config.sh ./version-test.patch ];
 
   src =
     if stdenv.system == "i686-linux" then
