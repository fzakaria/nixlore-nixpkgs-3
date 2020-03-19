From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generate-config.pl breaks on kernel compilation
Date: Thu, 19 Mar 2020 16:54:51 +0000
Message-ID: <82951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82951
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The program under `nixpkgs/pkgs/os-specific/linux/kernel/generate-config.pl` crashes when trying to generate a config for the kernel at line 81.
Output:
```
QUESTION:     Virtio network driver, NAME: VIRTIO_NET, ALTS: N/m/?, ANSWER: y
GOT: y
GOT:
GOT: CONFIG_VIRTIO_NET:
GOT:
GOT: This is the virtual network driver for virtio.  It can be used with
GOT: QEMU based VMMs (like KVM or Xen).  Say Y or M.
GOT:
GOT: Symbol: VIRTIO_NET [=n]
GOT: Type  : tristate
GOT: Prompt: Virtio network driver
GOT:   Location:
GOT:     -> Device Drivers
GOT:       -> Network device support (NETDEVICES [=y])
GOT:         -> Network core driver support (NET_CORE [=y])
GOT:   Defined at drivers/net/Kconfig:336
GOT:   Depends on: NETDEVICES [=y] && NET_CORE [=y] && VIRTIO [=m]
GOT:   Selects: NET_FAILOVER [=n]
GOT:
GOT:
GOT:
QUESTION:     Virtio network driver, NAME: VIRTIO_NET, ALTS: N/m/?, ANSWER: y
repeated question:     Virtio network driver at /nix/store/g96fjafw73gdsh3lvm6bz9q1jsxikvbq-generate-config.pl line 81.

Error in reading or end of file.

Error in reading or end of file.

Error in reading or end of file.
[...]
```
**To Reproduce**
Use [nixos-shell](https://github.com/Mic92/nixos-shell) from Mic92
and execute it `nixos-shell vm.nix`

file: vm.nix
```
{pkgs,  ...}:

let
   unstable = import <nixos-unstable> {};
  debug_kernel = unstable.pkgs.linux_5_4.override {
    kernelPatches = [ {
      name = "crashdump-config";
      patch = null;
      extraConfig = ''
        CRASH_DUMP y
        DEBUG_INFO y
        PROC_VMCORE y
        DEBUG_KERNEL y
        DEBUG_PAGEALLOC y
        DYNAMIC_DEBUG y
        DEBUG_MISC y
        PRINTK_CALLER y
        LOCKUP_DETECTOR y
        HARDLOCKUP_DETECTOR y
        NET_9P y
        NET_9P_VIRTIO y
        NET_9P_DEBUG y
        9P_FS y
        9P_FS_POSIX_ACL y
        9P_FS_SECURITY y
        VIRTIO_PCI y
        PCI y
        VIRTIO_NET y
        VIRTIO_BLK y
        VIRTIO_CONSOLE y
        HW_RANDOM n
        DRM_VIRTIO_GPU n
        VIRTIO_BALLOON n
        VIRTIO_INPUT n
        NETWORK_FILESYSTEMS y
        VIRTIO_PCI_LEGACY n
      '';
      } ];
  };
in {
  boot.kernelPackages = (pkgs.linuxPackagesFor debug_kernel);

  virtualisation.qemu.options = [ "-s -S -append 'nokaslr nopat nokaslr norandmaps'" ];
  virtualisation.graphics = true;

  nixos-shell.mounts.mountHome = false;
}
```
**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24-hardened, NixOS, 19.09.2257.64565f9d8ff (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2257.64565f9d8ff, nixos-unstable-20.09pre216896.0729b8c55e0"`
 - nixpkgs: `/home/lhebendanz/Projects/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82951
