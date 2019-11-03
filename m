From: "zokrezyl" <zokrezyl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lkvm: new/first version (unstable/master)
Date: Sun, 03 Nov 2019 11:07:18 +0000
Message-ID: <72699.patch.88a64f266bfb@nixpkgs.nixlore.dev>
In-Reply-To: <72699@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699/commits/88a64f266bfbd00dda5abffdb1925e87cc9d5fdf
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kvmtool/default.nix | 49 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kvmtool/default.nix

diff --git a/pkgs/os-specific/linux/kvmtool/default.nix b/pkgs/os-specific/linux/kvmtool/default.nix
new file mode 100644
index 000000000000..554774f3cd12
--- /dev/null
+++ b/pkgs/os-specific/linux/kvmtool/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchgit, libbfd, zlib, libaio, glibc }:
+
+stdenv.mkDerivation {
+  name = "kvmtool";
+  version = "unstable-2020-05-19";
+
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
+    rev = "b4fc4f605fc66a0942e88f37b3a4b18671e32b0c";
+    sha256 = "0kyb3rm98wzwgjs06crcgb39547rr4px4vap8ivm7yqnwbphr67f";
+  };
+
+  buildInputs = [ libbfd zlib libaio glibc glibc.static];
+
+  buildPhase = ''
+    make all
+  '';
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
+    description = "Native Linux KVM tool";
+    longDescription = ''
+      kvmtool is a lightweight tool for hosting KVM guests. As a pure virtualization
+      tool it only supports guests using the same architecture, though it supports
+      running 32-bit guests on those 64-bit architectures that allow this.
+
+      From the original announcement email:
+      -------------------------------------------------------
+      The goal of this tool is to provide a clean, from-scratch, lightweight
+      KVM host tool implementation that can boot Linux guest images (just a
+      hobby, won't be big and professional like QEMU) with no BIOS
+      dependencies and with only the minimal amount of legacy device
+      emulation.
+
+      It's great as a learning tool if you want to get your feet wet in
+      virtualization land: it's only 5 KLOC of clean C code that can already
+      boot a guest Linux image.
+
+      Right now it can boot a Linux image and provide you output via a serial
+      console, over the host terminal, i.e. you can use it to boot a guest
+      Linux image in a terminal or over ssh and log into the guest without
+      much guest or host side setup work needed.
+    '';
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ zokrezyl ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8774a23c70c7..c3acf56ed43a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17480,6 +17480,8 @@ in
 
   qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
 
+  kvmtool = callPackage ../os-specific/linux/kvmtool {};
+
   # See `xenPackages` source for explanations.
   # Building with `xen` instead of `xen-slim` is possible, but makes no sense.
   qemu_xen = lowPrio (qemu.override { hostCpuOnly = true; xenSupport = true; xen = xen-slim; });
