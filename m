From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failure with build-vm-with-bootloader
Date: Tue, 17 Apr 2018 01:57:01 +0000
Message-ID: <39036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39036
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For some reason, I've lost kernel console messages on boot and wanted to test in a VM if my changes would fix that thus I ran build-vm-with-bootloader (not sure build-vm would correctly pass the kernel parameters).

(Note: removing  `boot.kernelParams = [ "earlycon=ttyS0" "console=ttyS0" ];` made the messages appear again)

```
 
avril 17 10:39:53 jedha sudo[2799]:     teto : TTY=pts/3 ; PWD=/home/teto/dotfiles ; USER=root ; COMMAND=/run/current-system/sw/bin/nixos-rebuild -I nixos-config=/home/teto/dotfiles/nixpkgs/configuration-lenovo.nix -I nixpkgs=/home/teto/nixpkgs build-vm-with-bootloader
avril 17 10:39:53 jedha sudo[2799]: pam_unix(sudo:session): session opened for user root by (uid=0)
avril 17 10:39:53 jedha nix-daemon[3023]: accepted connection from pid 2804, user root (trusted)
avril 17 10:39:53 jedha nix-daemon[3023]: accepted connection from pid 2811, user root (trusted)
avril 17 10:39:53 jedha nix-daemon[3023]: accepted connection from pid 2816, user root (trusted)
avril 17 10:40:01 jedha systemd-udevd[577]: Specified group 'render' unknown
avril 17 10:40:01 jedha systemd-udevd[577]: Specified group 'kvm' unknown
avril 17 10:40:04 jedha sudo[2799]: pam_unix(sudo:session): session closed for user root

```

The reason for failure is not clear
```
copied source '/home/teto/nixpkgs/pkgs/tools/system/gptfdisk/cross-makefile.patch' -> '/nix/store/0vgcq0ddq6d2qn4bwnkgw54j8bmchlvv-cross-makefile.patch'
instantiated 'gptfdisk-1.0.3.tar.gz' -> '/nix/store/zkkq3ra0b2azi7k2wg84mynv0c67y1h9-gptfdisk-1.0.3.tar.gz.drv'
instantiated 'gptfdisk-1.0.3' -> '/nix/store/6s9zlxhqvg1jrk5pinx3njdi3qfqcg73-gptfdisk-1.0.3.drv'
evaluating file '/home/teto/nixpkgs/pkgs/tools/filesystems/mtools/default.nix'
instantiated 'mtools-4.0.18.tar.bz2' -> '/nix/store/mipz40qx404a87zd819i884g5xv12g1r-mtools-4.0.18.tar.bz2.drv'
instantiated 'mtools-4.0.18' -> '/nix/store/klr73a7dd3wm3fvyszcy2jwyw7d52y3w-mtools-4.0.18.drv'
instantiated 'nixos-boot-disk' -> '/nix/store/671pwzfiq5kh62yic1bfnb97v0q45212-nixos-boot-disk.drv'
instantiated 'run-nixos-vm' -> '/nix/store/0q08vs1bff884x4irfa9mamcn2c59jgp-run-nixos-vm.drv'
instantiated 'nixos-vm' -> '/nix/store/7wg6mnzx7rpvgg75wj8nr4d8dpknfr1b-nixos-vm.drv'
these derivations will be built:
  /nix/store/671pwzfiq5kh62yic1bfnb97v0q45212-nixos-boot-disk.drv
  /nix/store/0q08vs1bff884x4irfa9mamcn2c59jgp-run-nixos-vm.drv
  /nix/store/7wg6mnzx7rpvgg75wj8nr4d8dpknfr1b-nixos-vm.drv
setting up chroot environment in '/nix/store/671pwzfiq5kh62yic1bfnb97v0q45212-nixos-boot-disk.drv.chroot'
executing builder '/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh'
building '/nix/store/671pwzfiq5kh62yic1bfnb97v0q45212-nixos-boot-disk.drv'...
Formatting '/nix/store/j8lccwz4zm969szvsphbyxr177biphrn-nixos-boot-disk/disk.img', fmt=qcow2 size=41943040 cluster_size=65536 lazy_refcounts=off refcount_bits=16
QEMU 2.11.1 monitor - type 'help' for more information
(qemu) qemu-system-x86_64: -serial pty: char device redirected to /dev/pts/0 (label serial0)
note: keeping build directory '/tmp/nix-build-nixos-boot-disk.drv-1'
builder for '/nix/store/671pwzfiq5kh62yic1bfnb97v0q45212-nixos-boot-disk.drv' failed with exit code 1
cannot build derivation '/nix/store/0q08vs1bff884x4irfa9mamcn2c59jgp-run-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7wg6mnzx7rpvgg75wj8nr4d8dpknfr1b-nixos-vm.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7wg6mnzx7rpvgg75wj8nr4d8dpknfr1b-nixos-vm.drv' failed
```

My config is 
```
  boot.consoleLogLevel=6;
  boot.loader ={
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true; # allows to run $ efi...

  # a priori unused
    grub.device = "/dev/sda";
  };
```


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.09.git.ea145b6 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/home/teto/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39036
