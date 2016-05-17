From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Display drivers "ati_unfree" don't build on kernel 4.4
Date: Tue, 17 May 2016 08:47:03 +0000
Message-ID: <15513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15513
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Display drivers "ati_unfree" don't build on kernel 4.4 (current unstable). Rumors say kernels 4.3+ are not supported. But kernel 4.1 works for me. Maybe we should force change kernel packages when "ati_unfree" display driver is used?

Here is relevant build log

```
Verifying archive integrity... All good.
Uncompressing AMD Proprietary Driver-15.302...........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
+ case "$system" in
+ arch=x86_64
+ lib_arch=lib64
+ DIR_DEPENDING_ON_XORG_VERSION=xpic_64a
+ test -z ''
++ cd /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules
++ ls
+ kernelVersion=4.4.10
++ echo /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build
+ kernelBuild=/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build
++ echo /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source
+ linuxsources=/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source
+ COMPAT_ALLOC_USER_SPACE=arch_compat_alloc_user_space
+ for src_file in '$kernelBuild/arch/x86/include/asm/compat.h' '$linuxsources/arch/x86/include/asm/compat.h' '$kernelBuild/include/asm-x86_64/compat.h' '$linuxsources/include/asm-x86_64/compat.h' '$kernelBuild/include/asm/compat.h'
+ '[' -e /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/arch/x86/include/asm/compat.h ']'
+ for src_file in '$kernelBuild/arch/x86/include/asm/compat.h' '$linuxsources/arch/x86/include/asm/compat.h' '$kernelBuild/include/asm-x86_64/compat.h' '$linuxsources/include/asm-x86_64/compat.h' '$kernelBuild/include/asm/compat.h'
+ '[' -e /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/arch/x86/include/asm/compat.h ']'
+ break
+ '[' '!' -e /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/arch/x86/include/asm/compat.h ']'
++ cat /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/arch/x86/include/asm/compat.h
++ grep -c arch_compat_alloc_user_space
+ '[' 1 -gt 0 ']'
+ COMPAT_ALLOC_USER_SPACE=arch_compat_alloc_user_space
+ echo 'file /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/arch/x86/include/asm/compat.h says: COMPAT_ALLOC_USER_SPACE=arch_compat_alloc_user_space'
file /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/arch/x86/include/asm/compat.h says: COMPAT_ALLOC_USER_SPACE=arch_compat_alloc_user_space
+ PAGE_ATTR_FIX=0
+ setSMP
+ linuxincludes=/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include
+ '[' -f /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h ']'
+ autoconf_h=/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h
+ src_file=/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h
+ '[' -e /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h ']'
++ grep '#undef'
++ cat /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h
++ grep CONFIG_SMP -c
+ '[' 0 = 0 ']'
++ cat /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h
++ grep CONFIG_SMP
++ cut '-d ' -f3
+ SMP=1
+ echo 'file /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h says: SMP=1'
file /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/include/generated/autoconf.h says: SMP=1
+ '[' 1 = 0 ']'
+ '[' '!' 1 = 0 ']'
+ smp=-SMP
+ def_smp=-D__SMP__
+ setModVersions
+ grep CONFIG_MODVERSIONS=y /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build/.config
CONFIG_MODVERSIONS=y
+ def_modversions=-DMODVERSIONS
+ CC=gcc
+ MODULE=fglrx
+ LIBIP_PREFIX=/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/arch/x86_64/lib/modules/fglrx/build_mod
+ '[' -d /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/arch/x86_64/lib/modules/fglrx/build_mod ']'
++ gcc --version
++ grep -o -e ') .'
++ head -1
++ cut -d ' ' -f 2
+ GCC_MAJOR=5
+ cd ./common/lib/modules/fglrx/build_mod/2.6.x
+ echo .libfglrx_ip.a.GCC5.cmd
.libfglrx_ip.a.GCC5.cmd
+ echo 'This is a dummy file created to suppress this warning: could not find /lib/modules/fglrx/build_mod/2.6.x/.libfglrx_ip.a.GCC4.cmd for /lib/modules/fglrx/build_mod/2.6.x/libfglrx_ip.a.GCC4'
+ sed -i -e s@COMPAT_ALLOC_USER_SPACE@arch_compat_alloc_user_space@ ../kcl_ioctl.c
++ echo /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/arch/x86_64/lib/modules/fglrx/build_mod
++ sed -e 's|^\([^/]\)|../\1|'
+ make CC=gcc LIBIP_PREFIX=/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/arch/x86_64/lib/modules/fglrx/build_mod 'MODFLAGS=-DMODULE -DATI -DFGL -DPAGE_ATTR_FIX=0 -DCOMPAT_ALLOC_USER_SPACE=arch_compat_alloc_user_space -D__SMP__ -DMODVERSIONS' KVER=4.4.10 KDIR=/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build PAGE_ATTR_FIX=0 -j4
make -C /nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build SUBDIRS=/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x modules
make[1]: Entering directory '/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build'
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.o
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_acpi.o
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_debug.o
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_agp.o
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_ioctl.o
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_acpi.c:839:20: warning: 'KCL_ACPI_Slot_No_Hotplug' defined but not used [-Wunused-function]
 static acpi_status KCL_ACPI_Slot_No_Hotplug(KCL_ACPI_DevHandle handle, u32 lvl, void *data, void **rv)
                    ^
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_io.o
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c: In function 'firegl_major_proc_read':
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:634:9: error: void value not ignored as it ought to be
     len = seq_printf(m, "%d\n", major);
         ^
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c: In function 'KCL_fpu_save_init':
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:6458:49: error: 'XSTATE_FP' undeclared (first use in this function)
       if (!(fpu->state.xsave.header.xfeatures & XSTATE_FP))
                                                 ^
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:6458:49: note: each undeclared identifier is reported only once for each function it appears in
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c: At top level:
/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:6448:12: warning: 'KCL_fpu_save_init' defined but not used [-Wunused-function]
 static int KCL_fpu_save_init(struct task_struct *tsk)
            ^
  CC [M]  /tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_pci.o
/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/scripts/Makefile.build:258: recipe for target '/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.o' failed
make[4]: *** [/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.o] Error 1
make[4]: *** Waiting for unfinished jobs....
/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/source/Makefile:1384: recipe for target '_module_/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x' failed
make[3]: *** [_module_/tmp/nix-build-ati-drivers-15.12-4.4.10.drv-0/common/lib/modules/fglrx/build_mod/2.6.x] Error 2
Makefile:146: recipe for target 'sub-make' failed
make[2]: *** [sub-make] Error 2
Makefile:24: recipe for target '__sub-make' failed
make[1]: *** [__sub-make] Error 2
make[1]: Leaving directory '/nix/store/k5rdgq8rpia14hjbrra411d4cf45f1sw-linux-4.4.10-dev/lib/modules/4.4.10/build'
Makefile:88: recipe for target 'kmod_build' failed
make: *** [kmod_build] Error 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15513
