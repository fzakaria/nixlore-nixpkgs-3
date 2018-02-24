From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing VirtualBox from unstable
Date: Sat, 24 Feb 2018 02:52:25 +0000
Message-ID: <35440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35440
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is there a way to install the VirtualBox package and kernel modules from unstable on NixOS?

I posted a [question](https://stackoverflow.com/questions/48838411/install-virtualbox-modules-from-nixos-unstable-in-configuration-nix) about this on Stack Overflow, but so far I haven't been able to actually get it working.

Currently, I have a `configuration.nix` that looks like this:
```nix
{ config, pkgs, ... }:

let
  unstableTarball =
    fetchTarball
      https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz;
in
{
  #disabledModules = [ "virtualisation/virtualbox-host.nix" ];

  imports =
    [ # Include the results of the hardware scan.
      /etc/nixos/hardware-configuration.nix
    ];

  nixpkgs.config =
    let
      myconfig = {
        # Make sure that the Virtualbox Oracle Extensions are installed.
        virtualbox = {
          enableExtensionPack = true;
        };

        # Make sure that unfree packages are available.
        allowUnfree = true;
      };

      unstable = import unstableTarball {
        config = myconfig;
      };
    in
    {
      packageOverrides = pkgs: {
        unstable = unstable;
        virtualbox = unstable.virtualbox;
      };

      inherit (myconfig) virtualbox allowUnfree;
    };

  # Enable virtualbox.
  virtualisation.virtualbox.host.enable = true;

  ...

  system.stateVersion = "17.09";
}
```
Running nixos-rebuild with the above `configuration.nix` results in the following output.  The correct version of VirtualBox and the kernel modules are getting built (specific, the version of VirtualBox from unstable), but there appears to be a problem with the virtualbox kernel modules not being able to find the kernel headers:
```sh
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/3vz3wpmb9169382qpkwzlnpaglkwzk5d-virtualbox-modules-5.2.6-4.9.78.drv
  /nix/store/fgmwbgj60yj7x6k7gnyg1pd5n8y2xcia-kernel-modules.drv
  /nix/store/rzvm17nq1csa1s5r5hc2vgjvskngab3s-user-units.drv
  /nix/store/vqa3gqfx62a779m3l50lpzb9705cxjix-system-units.drv
  /nix/store/qszxymih2hxn7pyiryf7paky8x6miaj2-etc.drv
  /nix/store/xnqz3ng2bbsja839234vkcgxswbhj63g-kernel-modules-shrunk.drv
  /nix/store/8qvjnrlg7js10pz4nak94ncf2wz8s0a1-stage-1-init.sh.drv
  /nix/store/wacqjh64vmvqbfy2i4p1gifphrhv45dp-initrd.drv
  /nix/store/0lic4zwkbvgvvvzzk1c6nixaaprvw2hn-nixos-system-lemu8-17.09.2875.c2b668ee726.drv
building path(s) ‘/nix/store/nk2rkkaca922136sw56xzxfafaipwrfa-system-units’
building path(s) ‘/nix/store/kvwprzw73kjbd4lbps89c1gvyy3xj8g9-user-units’
building path(s) ‘/nix/store/fbhdgpg3249f2hslrdczla9n4hgp49qg-virtualbox-modules-5.2.6-4.9.78’
unpacking sources
unpacking source archive /nix/store/cqa4kc2538idygsnbinp0q00kzx4qmx8-virtualbox-5.2.6-modsrc
...
install-info: warning: no info dir entry in `/nix/store/93ism927hrih9farx9hbkkazli1yyd4h-system-path/share/info/time.info'
building path(s) ‘/nix/store/w55y2l96acc6f0hsw1ibrr3g3w4vhpjl-dbus-1’
building path(s) ‘/nix/store/g091c4vq35270wxchvfx6dzk7m3h6azm-unit-polkit.service’
building path(s) ‘/nix/store/q3adxzcgxd9a02mvhnxaqbbv7i57rzmm-unit-systemd-fsck-.service’
building path(s) ‘/nix/store/vl6k1hpd2z76biz4acv4ifk7ak5xv18z-unit-dbus.service’
building path(s) ‘/nix/store/nk2rkkaca922136sw56xzxfafaipwrfa-system-units’
building path(s) ‘/nix/store/kvwprzw73kjbd4lbps89c1gvyy3xj8g9-user-units’
/tmp/nix-build-virtualbox-modules-5.2.6-4.9.78.drv-0/virtualbox-5.2.6-modsrc/vboxdrv/Makefile.include.header:141: *** Error: unable to find the headers of the Linux kernel to build against. Specify KERN_VER=<version> (currently 4.9.78) and run Make again.  Stop.
make[3]: *** [/nix/store/4n7jhr0076d4jvrm7nn1sv0gy9k56gyj-linux-4.9.78-dev/lib/modules/4.9.78/source/scripts/Makefile.build:544: /tmp/nix-build-virtualbox-modules-5.2.6-4.9.78.drv-0/virtualbox-5.2.6-modsrc/vboxdrv] Error 2
make[2]: *** [/nix/store/4n7jhr0076d4jvrm7nn1sv0gy9k56gyj-linux-4.9.78-dev/lib/modules/4.9.78/source/Makefile:1497: _module_/tmp/nix-build-virtualbox-modules-5.2.6-4.9.78.drv-0/virtualbox-5.2.6-modsrc] Error 2
make[1]: *** [Makefile:150: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/4n7jhr0076d4jvrm7nn1sv0gy9k56gyj-linux-4.9.78-dev/lib/modules/4.9.78/build'
builder for ‘/nix/store/3vz3wpmb9169382qpkwzlnpaglkwzk5d-virtualbox-modules-5.2.6-4.9.78.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/fgmwbgj60yj7x6k7gnyg1pd5n8y2xcia-kernel-modules.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0lic4zwkbvgvvvzzk1c6nixaaprvw2hn-nixos-system-lemu8-17.09.2875.c2b668ee726.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0lic4zwkbvgvvvzzk1c6nixaaprvw2hn-nixos-system-lemu8-17.09.2875.c2b668ee726.drv’ failed
```
Is there a way to be able to install VirtualBox from unstable?

Pinging @flokli (the maintainer for VirtualBox) and @roberth (who graciously helped me get to this point on Stack Overflow).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2875.c2b668ee726"`
 - channels(illabout): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35440
