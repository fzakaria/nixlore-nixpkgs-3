From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/81] libvirt: use meson helper functions
Date: Sat, 26 Dec 2026 17:02:16 +0000
Message-ID: <607698.patch.a0a865d150f0@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/a0a865d150f01ec07a33fa84cc05cc05b2a93788
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 140 ++++++++++++++--------------
 1 file changed, 69 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 9c1df6e48a56..67d42632d231 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -288,80 +288,78 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     let
-      cfg = option: val: "-D${option}=${val}";
-      feat = option: enable: cfg option (if enable then "enabled" else "disabled");
-      driver = name: feat "driver_${name}";
-      storage = name: feat "storage_${name}";
+      driverEnable = name: lib.mesonEnable "driver_${name}";
+      storageEnable = name: lib.mesonEnable "storage_${name}";
     in
     [
       "--sysconfdir=/var/lib"
-      (cfg "install_prefix" (placeholder "out"))
-      (cfg "localstatedir" "/var")
-      (cfg "runstatedir" (if isDarwin then "/var/run" else "/run"))
-      (cfg "sshconfdir" "/etc/ssh/ssh_config.d")
-
-      (cfg "init_script" (if isDarwin then "none" else "systemd"))
-      (cfg "qemu_datadir" (lib.optionalString isDarwin "${qemu}/share/qemu"))
-
-      (feat "apparmor" isLinux)
-      (feat "attr" isLinux)
-      (feat "audit" isLinux)
-      (feat "bash_completion" true)
-      (feat "blkid" isLinux)
-      (feat "capng" isLinux)
-      (feat "curl" true)
-      (feat "docs" true)
-      (feat "expensive_tests" true)
-      (feat "firewalld" isLinux)
-      (feat "firewalld_zone" isLinux)
-      (feat "fuse" isLinux)
-      (feat "glusterfs" enableGlusterfs)
-      (feat "host_validate" true)
-      (feat "libiscsi" enableIscsi)
-      (feat "libnl" isLinux)
-      (feat "libpcap" true)
-      (feat "libssh2" true)
-      (feat "login_shell" isLinux)
-      (feat "nss" (isLinux && !stdenv.hostPlatform.isMusl))
-      (feat "numactl" isLinux)
-      (feat "numad" isLinux)
-      (feat "pciaccess" isLinux)
-      (feat "polkit" isLinux)
-      (feat "readline" true)
-      (feat "secdriver_apparmor" isLinux)
-      (feat "ssh_proxy" isLinux)
-      (feat "tests" true)
-      (feat "udev" isLinux)
-      (feat "json_c" true)
-      (feat "libvirtd" true)
-
-      (driver "ch" (isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64)))
-      (driver "esx" true)
-      (driver "interface" isLinux)
-      (driver "libvirtd" true)
-      (driver "libxl" enableXen)
-      (driver "lxc" isLinux)
-      (driver "network" true)
-      (driver "openvz" isLinux)
-      (driver "qemu" true)
-      (driver "remote" true)
-      (driver "secrets" true)
-      (driver "test" true)
-      (driver "vbox" true)
-      (driver "vmware" true)
-
-      (storage "dir" true)
-      (storage "disk" isLinux)
-      (storage "fs" isLinux)
-      (storage "gluster" enableGlusterfs)
-      (storage "iscsi" enableIscsi)
-      (storage "iscsi_direct" enableIscsi)
-      (storage "lvm" isLinux)
-      (storage "mpath" isLinux)
-      (storage "rbd" enableCeph)
-      (storage "scsi" true)
-      (storage "vstorage" isLinux)
-      (storage "zfs" enableZfs)
+      (lib.mesonOption "install_prefix" (placeholder "out"))
+      (lib.mesonOption "localstatedir" "/var")
+      (lib.mesonOption "runstatedir" (if isDarwin then "/var/run" else "/run"))
+      (lib.mesonOption "sshconfdir" "/etc/ssh/ssh_config.d")
+
+      (lib.mesonOption "init_script" (if isDarwin then "none" else "systemd"))
+      (lib.mesonOption "qemu_datadir" (lib.optionalString isDarwin "${qemu}/share/qemu"))
+
+      (lib.mesonEnable "apparmor" isLinux)
+      (lib.mesonEnable "attr" isLinux)
+      (lib.mesonEnable "audit" isLinux)
+      (lib.mesonEnable "bash_completion" true)
+      (lib.mesonEnable "blkid" isLinux)
+      (lib.mesonEnable "capng" isLinux)
+      (lib.mesonEnable "curl" true)
+      (lib.mesonEnable "docs" true)
+      (lib.mesonEnable "expensive_tests" true)
+      (lib.mesonEnable "firewalld" isLinux)
+      (lib.mesonEnable "firewalld_zone" isLinux)
+      (lib.mesonEnable "fuse" isLinux)
+      (lib.mesonEnable "glusterfs" enableGlusterfs)
+      (lib.mesonEnable "host_validate" true)
+      (lib.mesonEnable "libiscsi" enableIscsi)
+      (lib.mesonEnable "libnl" isLinux)
+      (lib.mesonEnable "libpcap" true)
+      (lib.mesonEnable "libssh2" true)
+      (lib.mesonEnable "login_shell" isLinux)
+      (lib.mesonEnable "nss" (isLinux && !stdenv.hostPlatform.isMusl))
+      (lib.mesonEnable "numactl" isLinux)
+      (lib.mesonEnable "numad" isLinux)
+      (lib.mesonEnable "pciaccess" isLinux)
+      (lib.mesonEnable "polkit" isLinux)
+      (lib.mesonEnable "readline" true)
+      (lib.mesonEnable "secdriver_apparmor" isLinux)
+      (lib.mesonEnable "ssh_proxy" isLinux)
+      (lib.mesonEnable "tests" true)
+      (lib.mesonEnable "udev" isLinux)
+      (lib.mesonEnable "json_c" true)
+      (lib.mesonEnable "libvirtd" true)
+
+      (driverEnable "ch" (isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64)))
+      (driverEnable "esx" true)
+      (driverEnable "interface" isLinux)
+      (driverEnable "libvirtd" true)
+      (driverEnable "libxl" enableXen)
+      (driverEnable "lxc" isLinux)
+      (driverEnable "network" true)
+      (driverEnable "openvz" isLinux)
+      (driverEnable "qemu" true)
+      (driverEnable "remote" true)
+      (driverEnable "secrets" true)
+      (driverEnable "test" true)
+      (driverEnable "vbox" true)
+      (driverEnable "vmware" true)
+
+      (storageEnable "dir" true)
+      (storageEnable "disk" isLinux)
+      (storageEnable "fs" isLinux)
+      (storageEnable "gluster" enableGlusterfs)
+      (storageEnable "iscsi" enableIscsi)
+      (storageEnable "iscsi_direct" enableIscsi)
+      (storageEnable "lvm" isLinux)
+      (storageEnable "mpath" isLinux)
+      (storageEnable "rbd" enableCeph)
+      (storageEnable "scsi" true)
+      (storageEnable "vstorage" isLinux)
+      (storageEnable "zfs" enableZfs)
     ];
 
   doCheck = true;
