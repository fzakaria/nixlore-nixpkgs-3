From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.vendor-reset: add udev rules
Date: Thu, 17 Dec 2026 16:27:49 +0000
Message-ID: <603830.patch.7af084e4f95a@nixpkgs.nixlore.dev>
In-Reply-To: <603830@nixpkgs.nixlore.dev>
References: <603830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603830/commits/7af084e4f95ae0fb3c064626b65f8eec47f509ad
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/issues/332270

```text
./result
└── lib
    ├── modules
    │   └── 6.18.68
    │       └── kernel
    │           └── drivers
    │               └── misc
    │                   ├── vendor-reset.ko.cer
    │                   └── vendor-reset.ko.xz
    └── udev
        └── rules.d
            └── 99-vendor-reset.rules
```

```text
$ cat ./result/lib/udev/rules.d/99-vendor-reset.rules
        # Rules to ensure vendor-reset is loaded and the reset_method for our devices is set to 'device_specific' for kernel 5.15+
        # (the module must be loaded, otherwise setting this may fail)
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x1002", ATTR{device}=="0x67c0", RUN+="/bin/sh -c '/nix/store/0gl7jm2bk229b2vg6fgh537lws0sryxj-kmod-31/bin/modprobe vendor-reset; echo device_
        specific > /sys$env{DEVPATH}/reset_method'"
        ...
        ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x1002", ATTR{device}=="0x1681", RUN+="/bin/sh -c '/nix/store/0gl7jm2bk229b2vg6fgh537lws0sryxj-kmod-31/bin/modprobe vendor-reset; echo device_specific > /sys$env{DEVPATH}/reset_method'"
```
---
 pkgs/os-specific/linux/vendor-reset/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index 3df63dac1896..d68386301f70 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -4,6 +4,7 @@
   kernel,
   kernelModuleMakeFlags,
   lib,
+  kmod,
 }:
 
 let
@@ -26,6 +27,10 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "pic" ];
 
+  prePatch = ''
+    substituteInPlace udev/99-vendor-reset.rules --replace-fail /sbin/modprobe ${kmod}/bin/modprobe
+  '';
+
   makeFlags = kernelModuleMakeFlags ++ [
     "KVER=${kernel.modDirVersion}"
     "KDIR=${KDIR}/build"
@@ -41,6 +46,11 @@ stdenv.mkDerivation {
     "M=$(PWD)"
   ];
 
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d/
+    install -Dm444 udev/99-vendor-reset.rules $out/lib/udev/rules.d/
+  '';
+
   meta = {
     description = "Linux kernel vendor specific hardware reset module";
     homepage = "https://github.com/gnif/vendor-reset";
