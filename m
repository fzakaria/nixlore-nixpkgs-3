From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy340 broken
Date: Thu, 03 Mar 2016 20:44:11 +0000
Message-ID: <13658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13658
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  Linux thall 4.1.17 #1-NixOS SMP Sun Jan 31 19:23:48 UTC 2016 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03pre76756.885acea (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.1
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.03pre77568.40c586b
- nix-channel --list
  nixos https://nixos.org/channels/nixos-unstable
## Describe your issue here

Unable to build nvidiaLegacy340
### Expected result

No erros
### Actual result
```
...
/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel/nv-procfs.c:555:5: error: void value not ignored as it ought to be
     return seq_puts(s, s->private);
     ^
/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel/nv-procfs.c:556:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel/nv-procfs.c: In function 'nv_procfs_read_registry':
/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel/nv-procfs.c:360:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
/nix/store/lcf13hj02k34ry8vbipz8vd4858chf0k-linux-4.4.2-dev/lib/modules/4.4.2/source/scripts/Makefile.build:258: recipe for target '/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel/nv-procfs.o' failed
make[3]: *** [/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel/nv-procfs.o] Error 1
/nix/store/lcf13hj02k34ry8vbipz8vd4858chf0k-linux-4.4.2-dev/lib/modules/4.4.2/source/Makefile:1384: recipe for target '_module_/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel' failed
make[2]: *** [_module_/tmp/nix-build-nvidia-x11-340.76-4.4.2.drv-0/kernel] Error 2
make[2]: Leaving directory '/nix/store/lcf13hj02k34ry8vbipz8vd4858chf0k-linux-4.4.2-dev/lib/modules/4.4.2/build'
Makefile:146: recipe for target 'sub-make' failed
make[1]: *** [sub-make] Error 2
make[1]: Leaving directory '/nix/store/lcf13hj02k34ry8vbipz8vd4858chf0k-linux-4.4.2-dev/lib/modules/4.4.2/source'
NVIDIA: left KBUILD.
nvidia.ko failed to build!
Makefile:181: recipe for target 'nvidia.ko' failed
make: *** [nvidia.ko] Error 1
builder for ‘/nix/store/0b9ba42ra1wa6ic0f1gnf114w00s0z34-nvidia-x11-340.76-4.4.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/lxmg9k8qi6qjxqz5npm2gdspachiw9pf-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/il89wd7zk40c8zzk7aly72dak7xgr26i-kernel-modules.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/9wxwy3x1k9d7vx1r2cs9vk6jjrz63r07-nvidia-x11-340.76’
cannot build derivation ‘/nix/store/fan4ni9hp6rijkyjs703zh117gdbq73b-opengl-drivers.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/c7gv734cy9fr71n3ak6f2gn1h9lzsyqj-stage-2-init.sh’
cannot build derivation ‘/nix/store/y3vqbas2cc5aqivp920l3ndrpbvb5d67-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hh4hllq7ckrw5721nw8xazr12aliz8vr-nixos-system-thall-16.03pre77568.40c586b.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hh4hllq7ckrw5721nw8xazr12aliz8vr-nixos-system-thall-16.03pre77568.40c586b.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13658
