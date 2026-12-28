From: "Arzumify" <arzumify@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sd-image: remove base profile being imported by default and factor out into different files
Date: Mon, 28 Dec 2026 15:14:39 +0000
Message-ID: <608531.patch.049e8b90f513@nixpkgs.nixlore.dev>
In-Reply-To: <608531@nixpkgs.nixlore.dev>
References: <608531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608531/commits/049e8b90f513b478fc64da9de2faaa602689d33a
X-GitHub-Login: Arzumify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the user to use a minimal or custom profile, which fixes issues like sd-image not building with perlless.
Changes are breaking to maintain convention with nixos/netboot, though I'm not sure if this is the correct approach.
---
 nixos/modules/installer/sd-card/sd-image-aarch64-base.nix   | 6 ++++++
 .../installer/sd-card/sd-image-aarch64-installer-base.nix   | 6 ++++++
 .../sd-card/sd-image-aarch64-installer-minimal.nix          | 6 ++++++
 .../modules/installer/sd-card/sd-image-aarch64-minimal.nix  | 6 ++++++
 .../installer/sd-card/sd-image-aarch64-new-kernel-base.nix  | 6 ++++++
 .../sd-card/sd-image-aarch64-new-kernel-installer-base.nix  | 6 ++++++
 .../sd-image-aarch64-new-kernel-installer-minimal.nix       | 6 ++++++
 .../sd-card/sd-image-aarch64-new-kernel-minimal.nix         | 6 ++++++
 .../sd-image-aarch64-new-kernel-no-zfs-installer-base.nix   | 6 ++++++
 ...sd-image-aarch64-new-kernel-no-zfs-installer-minimal.nix | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-aarch64.nix        | 1 -
 .../sd-card/sd-image-armv7l-multiplatform-base.nix          | 6 ++++++
 .../sd-image-armv7l-multiplatform-installer-base.nix        | 6 ++++++
 .../sd-image-armv7l-multiplatform-installer-minimal.nix     | 6 ++++++
 .../sd-card/sd-image-armv7l-multiplatform-minimal.nix       | 6 ++++++
 .../installer/sd-card/sd-image-armv7l-multiplatform.nix     | 1 -
 .../modules/installer/sd-card/sd-image-powerpc64le-base.nix | 6 ++++++
 .../installer/sd-card/sd-image-powerpc64le-minimal.nix      | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-powerpc64le.nix    | 1 -
 .../installer/sd-card/sd-image-riscv64-qemu-base.nix        | 6 ++++++
 .../sd-card/sd-image-riscv64-qemu-installer-base.nix        | 6 ++++++
 .../sd-card/sd-image-riscv64-qemu-installer-minimal.nix     | 6 ++++++
 .../installer/sd-card/sd-image-riscv64-qemu-minimal.nix     | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix   | 1 -
 nixos/modules/installer/sd-card/sd-image-x86_64-base.nix    | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-x86_64-minimal.nix | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-x86_64.nix         | 1 -
 27 files changed, 132 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-installer-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-installer-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-powerpc64le-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-powerpc64le-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-riscv64-qemu-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-riscv64-qemu-minimal.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-x86_64-base.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-x86_64-minimal.nix

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-base.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-base.nix
new file mode 100644
index 000000000000..c10a3be6d8d1
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-installer-base.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-installer-base.nix
new file mode 100644
index 000000000000..6fa691267620
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-installer-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-installer.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-installer-minimal.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-installer-minimal.nix
new file mode 100644
index 000000000000..2a235d603904
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-installer-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-installer.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-minimal.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-minimal.nix
new file mode 100644
index 000000000000..2bb139cb1a2d
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-base.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-base.nix
new file mode 100644
index 000000000000..876c0e3907df
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-new-kernel.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-base.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-base.nix
new file mode 100644
index 000000000000..bc29bc66683b
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-new-kernel-installer.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-minimal.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-minimal.nix
new file mode 100644
index 000000000000..b1807a6ed77e
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-new-kernel-installer.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-minimal.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-minimal.nix
new file mode 100644
index 000000000000..02b06c47dc3f
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-new-kernel.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-base.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-base.nix
new file mode 100644
index 000000000000..130dd3cffc59
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-new-kernel-no-zfs-installer.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-minimal.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-minimal.nix
new file mode 100644
index 000000000000..b81944baa5d3
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-no-zfs-installer-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-aarch64-new-kernel-no-zfs-installer.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index 107879c188f1..db2e3e83dfb9 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -9,7 +9,6 @@
 
 {
   imports = [
-    ../../profiles/base.nix
     ./sd-image.nix
   ];
 
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-base.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-base.nix
new file mode 100644
index 000000000000..1daa90c202c3
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-armv7l-multiplatform.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-base.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-base.nix
new file mode 100644
index 000000000000..e2be48546b2d
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-armv7l-multiplatform-installer.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-minimal.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-minimal.nix
new file mode 100644
index 000000000000..abc8a9648933
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-armv7l-multiplatform-installer.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-minimal.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-minimal.nix
new file mode 100644
index 000000000000..94b8f8ccce46
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-armv7l-multiplatform.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
index 1fa88ad280ef..29ec251d1289 100644
--- a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
@@ -9,7 +9,6 @@
 
 {
   imports = [
-    ../../profiles/base.nix
     ./sd-image.nix
   ];
 
diff --git a/nixos/modules/installer/sd-card/sd-image-powerpc64le-base.nix b/nixos/modules/installer/sd-card/sd-image-powerpc64le-base.nix
new file mode 100644
index 000000000000..550b10716ba7
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-powerpc64le-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-powerpc64le.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-powerpc64le-minimal.nix b/nixos/modules/installer/sd-card/sd-image-powerpc64le-minimal.nix
new file mode 100644
index 000000000000..f83816513642
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-powerpc64le-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-powerpc64le.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix b/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix
index 4f857d0ebc06..df54a61400c5 100644
--- a/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix
+++ b/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix
@@ -9,7 +9,6 @@
 
 {
   imports = [
-    ../../profiles/base.nix
     ../../profiles/installation-device.nix
     ./sd-image.nix
   ];
diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-base.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-base.nix
new file mode 100644
index 000000000000..a7766432876b
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-riscv64-qemu.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-base.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-base.nix
new file mode 100644
index 000000000000..8d86d77d7ddb
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-riscv64-qemu-installer.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-minimal.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-minimal.nix
new file mode 100644
index 000000000000..9b55fd74c494
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-riscv64-qemu-installer.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-minimal.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-minimal.nix
new file mode 100644
index 000000000000..bfae91c4dccc
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-riscv64-qemu.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
index e4bfa7591b62..d648d4dab647 100644
--- a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
@@ -9,7 +9,6 @@
 
 {
   imports = [
-    ../../profiles/base.nix
     ./sd-image.nix
   ];
 
diff --git a/nixos/modules/installer/sd-card/sd-image-x86_64-base.nix b/nixos/modules/installer/sd-card/sd-image-x86_64-base.nix
new file mode 100644
index 000000000000..65779ae03010
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-x86_64-base.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-x86_64.nix
+    ../../profiles/base.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-x86_64-minimal.nix b/nixos/modules/installer/sd-card/sd-image-x86_64-minimal.nix
new file mode 100644
index 000000000000..c6b75aa2944e
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-x86_64-minimal.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ./sd-image-x86_64.nix
+    ../../profiles/minimal.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-x86_64.nix b/nixos/modules/installer/sd-card/sd-image-x86_64.nix
index 731ab0fa88a4..80ec5113b007 100644
--- a/nixos/modules/installer/sd-card/sd-image-x86_64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-x86_64.nix
@@ -11,7 +11,6 @@
 
 {
   imports = [
-    ../../profiles/base.nix
     ./sd-image.nix
   ];
 
