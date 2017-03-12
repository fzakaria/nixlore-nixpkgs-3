From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee does not build on 17.03
Date: Sun, 12 Mar 2017 17:52:55 +0000
Message-ID: <23799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23799
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On the 17.03 branch, `bumblee` cannot be built.

### Steps to reproduce

Use the following `configuration.nix` to `nixos-rebuild build`:

```nix
{
  imports = [];

  boot = {
    loader.grub = {
      version = 1;
      device = "/dev/sda";
    };
  };

  fileSystems."/" =
    { device = "/dev/sda1";
      fsType = "ext4";
    };

  hardware.bumblebee.enable = true;
  nixpkgs.config.allowUnfree = true;
}
```

Build log:

```
➜  nixpkgs git:(release-17.03) ✗ NIXOS_CONFIG=/home/ollie/nixpkgs/configuration.nix nixos-rebuild build                                                             ~/nixpkgs
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/r86cn30984i9mc5r3d3dq6qsrir6dzmj-bumblebee-3.2.1.drv
  /nix/store/18dvgz25d64z9hrj16ss64m13dk1i6pr-system-path.drv
  /nix/store/ahsv4yr5584a3myylb71w2fbid30qabl-dbus-1.drv
  /nix/store/mha32sb6bdivl932c7acwy5valxjiyp7-unit-dbus.service.drv
  /nix/store/gi5iyq32749hyadbdjckmw3fbgj7kzq1-user-units.drv
  /nix/store/gb5yr4m3wvs2zjrark64bg1v5gmaddaw-unit-polkit.service.drv
  /nix/store/q07gslxbh53mijdbxzk7dshigw9z4brq-unit-bumblebeed.service.drv
  /nix/store/yh80wgs7fymdyz5ynngv6b6ywz6pqsy7-system-units.drv
  /nix/store/042nl9prni3hhi0h3qaqhwg59d4i04h9-etc.drv
  /nix/store/v3njfa7j6vlx75b98nfw3hr33mmz9h5g-nixos-system-nixos-17.03beta320.ade5837.drv
building path(s) ‘/nix/store/mjhqlfilaqzknjy1kxc7mslrliyghqib-bumblebee-3.2.1’
unpacking sources
unpacking source archive /nix/store/3h76c30ipnchsz2d18wbmqn8mlpviwr6-bumblebee-3.2.1.tar.gz
source root is bumblebee-3.2.1
setting SOURCE_DATE_EPOCH to timestamp 1366991423 of file bumblebee-3.2.1/VERSION
patching sources
applying patch /nix/store/v45qbhln8rf90568jhmza58jvzhlb17w-nixos.patch
patching file conf/xorg.conf.nouveau
patching file conf/xorg.conf.nvidia
patching file src/bbsecondary.c
applying patch /nix/store/ss2ryfgmlriv96k4ag9i88bzspwfhanb-1ada79fe5916961fc4e4917f8c63bb184908d986.patch
patching file src/module.c
applying patch /nix/store/0rnayiv1da99iw3iysmfgh0rdl0mjv0d-deceb14cdf2c90ff64ebd1010a674305464587da.patch
patching file Makefile.am
patching file Makefile.am
patching file README.markdown
patching file configure.ac
patching file src/bbconfig.c
patching file src/bbconfig.h
patching file src/bblogger.c
Hunk #1 succeeded at 225 (offset -3 lines).
Hunk #2 succeeded at 254 (offset -3 lines).
patching file src/bumblebeed.c
patching file src/bumblebeed.c
patching file src/bumblebeed.c
patching file src/bumblebeed.c
patching file src/bumblebeed.c
patching file src/module.c
patching file src/module.c
patching file src/module.c
patching file src/module.c
patching file src/module.c
patching file src/optirun.c
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/mjhqlfilaqzknjy1kxc7mslrliyghqib-bumblebee-3.2.1 --with-udev-rules=$out/lib/udev/rules.d CONF_LDPATH_NVIDIA=/nix/store/ljllkmy36znn28hb92p1gi41s285mnaj-nvidia-x11-375.26-4.9.13/lib:/nix/store/gwkpc014d8p8v8d8h4cgsa0kc4fanwyc-libglvnd-2016-12-22/lib:/nix/store/01nqn3rn5a9f35jyi8x485qjcfhikxxx-nvidia-x11-375.26/lib:/nix/store/pmvjgqpfahd9qbvynbb4mw2ln3n7sayr-libglvnd-2016-12-22/lib CONF_MODPATH_NVIDIA=/nix/store/sdqa3xdy5pywkar948vfa0x1f1kqiwv4-nvidia-x11-375.26-4.9.13-bin/lib/xorg/modules 
checking for a BSD-compatible install... /nix/store/5lfwsx1nkrcqp7p24qr8z4wiwfxx5idv-coreutils-8.26/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/5lfwsx1nkrcqp7p24qr8z4wiwfxx5idv-coreutils-8.26/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking how to create a pax tar archive... gnutar
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of gcc... none
checking whether gcc and cc understand -c and -o together... yes
checking for help2man... /nix/store/waa08hca7l1ia5wbj5wx1aqgsi4261vv-help2man-1.47.4/bin/help2man
checking for pkg-config... /nix/store/jcjkq069c3yj344clhkwfgvrgrpizmpy-pkg-config-0.29/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for x11... yes
checking for glib... yes
checking for libbsd... yes
configure: creating ./config.status
config.status: creating Makefile
./config.status: line 966: /nix/store/hkzcransq2fc2rd47rph5gifr06nw7lz-gawk-4.1.3/bin/gawk: cannot execute binary file: Exec format error
config.status: error: could not create Makefile
builder for ‘/nix/store/r86cn30984i9mc5r3d3dq6qsrir6dzmj-bumblebee-3.2.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/18dvgz25d64z9hrj16ss64m13dk1i6pr-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/q07gslxbh53mijdbxzk7dshigw9z4brq-unit-bumblebeed.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ahsv4yr5584a3myylb71w2fbid30qabl-dbus-1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gb5yr4m3wvs2zjrark64bg1v5gmaddaw-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mha32sb6bdivl932c7acwy5valxjiyp7-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yh80wgs7fymdyz5ynngv6b6ywz6pqsy7-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/gi5iyq32749hyadbdjckmw3fbgj7kzq1-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/042nl9prni3hhi0h3qaqhwg59d4i04h9-etc.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/v3njfa7j6vlx75b98nfw3hr33mmz9h5g-nixos-system-nixos-17.03beta320.ade5837.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/v3njfa7j6vlx75b98nfw3hr33mmz9h5g-nixos-system-nixos-17.03beta320.ade5837.drv’ failed
```

## Technical details

* Nixpkgs version: `17.03beta320.ade5837`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23799
