From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11 384.98 no longer compiles with linuxPackages_latest 4.14.9 on NixOS 17.09
Date: Mon, 01 Jan 2018 18:27:00 +0000
Message-ID: <33284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33284
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Linux kernel upgrade from 4.14.8 to 4.14.9 has broken the NVIDIA driver (as [previously noted](https://github.com/NixOS/nixpkgs/pull/33049#issuecomment-354430522)).

### Steps to reproduce

Try to `nixos-rebuild` a NixOS 17.09 configuration including:

```
boot.kernelPackages = pkgs.linuxPackages_latest;
services.xserver.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
```

and you get:

```
  CC [M]  /tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/nvidia-uvm/uvm8_va_block.o
In file included from /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/arch/x86/include/asm/cpufeature.h:5:0,
                 from /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/arch/x86/include/asm/thread_info.h:53,
                 from /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/include/linux/thread_info.h:38,
                 from /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/arch/x86/include/asm/preempt.h:7,
                 from /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/include/linux/preempt.h:81,
                 from /nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/include/linux/spinlock.h:51,
                 from /tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/common/inc/nv-lock.h:16,
                 from /tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/common/inc/nv-linux.h:19,
                 from /tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/nvidia-uvm/uvm_linux.h:39,
                 from /tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/nvidia-uvm/uvm8_va_block.c:24:
/tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/nvidia-uvm/uvm8_va_block.c: In function 'block_cpu_fault_locked':
/nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/arch/x86/include/asm/processor.h:826:39: error: implicit declaration of function 'task_stack_page' [-Werror=implicit-function-declaration]
  unsigned long __ptr = (unsigned long)task_stack_page(task); \
                                       ^
/nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/arch/x86/include/asm/processor.h:900:26: note: in expansion of macro 'task_pt_regs'
 #define KSTK_EIP(task)  (task_pt_regs(task)->ip)
                          ^~~~~~~~~~~~
/tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/nvidia-uvm/uvm8_va_block.c:8771:41: note: in expansion of macro 'KSTK_EIP'
                                         KSTK_EIP(current));
                                         ^~~~~~~~
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/scripts/Makefile.build:315: /tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel/nvidia-uvm/uvm8_va_block.o] Error 1
make[2]: *** [/nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source/Makefile:1504: _module_/tmp/nix-build-nvidia-x11-384.98-4.14.9.drv-0/kernel] Error 2
make[2]: Leaving directory '/nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/build'
make[1]: *** [Makefile:146: sub-make] Error 2
make[1]: Leaving directory '/nix/store/9q9if9zjj1d2w9ffl966l00bln5lxx02-linux-4.14.9-dev/lib/modules/4.14.9/source'
make: *** [Makefile:81: modules] Error 2
builder for ‘/nix/store/v6v45g5mr9k33salinf5yvwdmjbmfdvj-nvidia-x11-384.98-4.14.9.drv’ failed with exit code 2
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.8, NixOS, 17.09.2476.53e6d671a96 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2498.a9ffb7b0b5a, nixos-unstable-18.03pre123130.1bc288591ea"`
 - channels(anders): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33284
