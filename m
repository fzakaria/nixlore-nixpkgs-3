From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.vmware: install modules through modules_install
Date: Fri, 18 Dec 2026 05:01:26 +0000
Message-ID: <604063.patch.af5c2488c408@nixpkgs.nixlore.dev>
In-Reply-To: <604063@nixpkgs.nixlore.dev>
References: <604063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604063/commits/af5c2488c4081897ef2de90aa590b2fa5b694a7e
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── misc
                ├── vmmon.ko
                └── vmnet.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── misc
                ├── vmmon.ko.cer
                └── vmmon.ko.xz
```
---
 pkgs/os-specific/linux/vmware/default.nix | 30 +++++++++++++++++------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index 37d7f43fc931..6a6a8ff23283 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -4,9 +4,13 @@
   fetchFromGitHub,
   kernel,
   kmod,
+  kernelModuleMakeFlags,
   gnugrep,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation {
   pname = "vmware-modules";
   version = "workstation-25h2-20251015-${kernel.version}";
@@ -26,20 +30,30 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace '/lib/modules/$(VM_UNAME)/misc' "$out/lib/modules/${kernel.modDirVersion}/misc" \
-      --replace /sbin/modinfo "${kmod}/bin/modinfo" \
-      --replace 'test -z "$(DESTDIR)"' "0"
+      --replace-fail '/lib/modules/$(VM_UNAME)/misc' "$out/lib/modules/${kernel.modDirVersion}/misc" \
+      --replace-fail /sbin/modinfo "${kmod}/bin/modinfo" \
+      --replace-fail 'test -z "$(DESTDIR)"' "0"
 
     for module in "vmmon-only" "vmnet-only"; do
       substituteInPlace "./$module/Makefile" \
-        --replace '/lib/modules/' "${kernel.dev}/lib/modules/" \
-        --replace /bin/grep "${gnugrep}/bin/grep"
+        --replace-fail '/lib/modules/' "${kernel.dev}/lib/modules/" \
+        --replace-fail /bin/grep "${gnugrep}/bin/grep"
     done
   '';
 
-  preInstall = ''
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/misc"
-  '';
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=misc"
+  ];
+
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)/vmmon-only"
+  ];
 
   meta = {
     description = "Kernel modules needed for VMware hypervisor";
