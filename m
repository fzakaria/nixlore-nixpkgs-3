From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acpi_call broken on kernel linux 5.6.2
Date: Wed, 08 Apr 2020 02:41:57 +0000
Message-ID: <84688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84688
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On the latest kernel, `acpi_call` has been broken (refused to build).

**To Reproduce**
Steps to reproduce the behavior:
Use following in your configuration.
```nix
boot.kernelPackages = pkgs.linuxPackages_latest;
boot.extraModulePackages = with config.boot.kernelPackages; [ acpi_call ];
```

**Expected behavior**
`acpi_call` builds successfully.

**Additional context**
Log for build failure:
```
building '/nix/store/ksbsba0j1dhldd9ai46b05zsb9fgsk82-acpi-call-5.6.2.drv'...
unpacking sources
unpacking source archive /nix/store/0l1gir756vlp7m0hl0ycrl9d042cmvvb-acpi_call-ac67445
source root is acpi_call-ac67445
patching sources
applying patch /nix/store/8qdch3jnmy4x8jv83gxaj11fn4zca4r0-67.patch
patching file acpi_call.c
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash
make -C /nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/build M=/build/acpi_call-ac67445 modules
make[1]: Entering directory '/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/build'
copying path '/nix/store/8bvrb02jy35y404mka1nc5z0513z0ily-libvirt-glib-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kfhz0gayhhb1ngizwd9h4flgbpwcvkxl-python2.7-deluge-1.3.15' from 'https://cache.nixos.org'...
  CC [M]  /build/acpi_call-ac67445/acpi_call.o
/build/acpi_call-ac67445/acpi_call.c: In function 'init_acpi_call':
/build/acpi_call-ac67445/acpi_call.c:355:53: error: passing argument 4 of 'proc_create' from incompatible pointer type [-Werror=incompatible-pointer-types]
  355 |                                                     &proc_acpi_operations);
      |                                                     ^~~~~~~~~~~~~~~~~~~~~
      |                                                     |
      |                                                     struct file_operations *
In file included from /build/acpi_call-ac67445/acpi_call.c:6:
/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/include/linux/proc_fs.h:64:24: note: expected 'const struct proc_ops *' but argument is of type 'struct file_operations *'
   64 | struct proc_dir_entry *proc_create(const char *name, umode_t mode, struct proc_dir_entry *parent, const struct proc_ops *proc_ops);
      |                        ^~~~~~~~~~~
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/scripts/Makefile.build:268: /build/acpi_call-ac67445/acpi_call.o] Error 1
make[2]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/Makefile:1683: /build/acpi_call-ac67445] Error 2
make[1]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/Makefile:180: sub-make] Error 2
make[1]: Leaving directory '/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/build'
make: *** [Makefile:8: default] Error 2
builder for '/nix/store/ksbsba0j1dhldd9ai46b05zsb9fgsk82-acpi-call-5.6.2.drv' failed with exit code 2
copying path '/nix/store/31a5r4k9qsgg1myaablawc2q1l09vc7h-python3.7-libvirt-6.1.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/6svs75qv4ly26a1cqib4jjbpvl5p8lpp-kernel-modules.drv': 1 dependencies couldn't be built
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.2, NixOS, 20.09pre220217.39247f8d04c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre220217.39247f8d04c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84688
