From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Fri, 27 Mar 2020 13:03:01 +0000
Message-ID: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I recently changed the system to ~nixos-18.03~ nixos-20.03 channel. Everything went fine except for my nvidia graphics driver. I have an optimus setup with legacy driver and did not change anything to my working 19.09 configuration. Meanwhile I upgraded the whole system successfully with intel instead of nvidia driver. So the upgrade is working, but nvidia is failing.

During upgrade the compilation of nvidia driver is failing.

**Expected behavior**
The upgrade should not fail.

**Relevant part of output**
```
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1527227501 of file ./nvidia-bug-report.sh
patching sources
applying patch /nix/store/zc1arail4x3b8gcwdrvh8ybiib2inlxw-vm_operations_struct-fault.patch
patching file kernel/uvm/nvidia_uvm_lite.c
configuring
no configure script, doing nothing
building
Building linux driver against kernel: /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev
NVIDIA: calling KBUILD...
make[1]: Entering directory '/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source'
make -C /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/build -f /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/Makefile modules
make[2]: Entering directory '/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/build'
make -f /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/Makefile syncconfig
if [ -f /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/.config -o \
         -d /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/include/config -o \
         -d /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/arch/x86/include/generated ]; then \
        echo >&2 "***"; \
        echo >&2 "*** The source tree is not clean, please run 'make ARCH=x86_64 mrproper'"; \
        echo >&2 "*** in /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source";\
        echo >&2 "***"; \
        false; \
fi
make -f /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/scripts/Makefile.build obj=scripts/basic
ln -fsn /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source source
ln: failed to create symbolic link 'source': Permission denied
make[3]: *** [/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/Makefile:513: outputmakefile] Error 1
make[3]: *** Waiting for unfinished jobs....
  gcc -Wp,-MD,scripts/basic/.fixdep.d -Wall -Wmissing-prototypes -Wstrict-prototypes -O2 -fomit-frame-pointer -std=gnu89       -I ./scripts/basic   -o scripts/basic/fixdep /nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/scripts/basic/fixdep.c   
/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/scripts/basic/fixdep.c:410:1: fatal error: opening dependency file scripts/basic/.fixdep.d: Permission denied
  410 | }
      | ^
compilation terminated.
make[4]: *** [scripts/Makefile.host:107: scripts/basic/fixdep] Error 1
make[3]: *** [/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/Makefile:500: scripts_basic] Error 2
make[2]: *** [/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source/Makefile:677: include/config/auto.conf.cmd] Error 2
make[2]: *** [include/config/auto.conf.cmd] Deleting file 'include/config/tristate.conf'
make[2]: unlink: include/config/tristate.conf: Permission denied
make[2]: Leaving directory '/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/build'
make[1]: *** [Makefile:179: sub-make] Error 2
make[1]: Leaving directory '/nix/store/z1bw23c4bicc1q5kghf5np7gs5hkrk32-linux-5.4.27-dev/lib/modules/5.4.27/source'
NVIDIA: left KBUILD.
nvidia.ko failed to build!
make: *** [Makefile:192: nvidia.ko] Error 1
builder for '/nix/store/s4mqxzkh70r67y3z61alzls7ws4gmhfb-nvidia-x11-340.107-5.4.27.drv' failed with exit code 2
cannot build derivation '/nix/store/62nwxvlhlxhf4hiin6bc88v54ciw79fb-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dnqm6lxnrrb70g3vkhdy8jd2hhmkjs3q-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i0kjgw80s62r4k4cixmr71xhbn0wv6a9-linux-5.4.27-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/da4mbmlgqy7rk1vja9kj20n502iri81s-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwa2m875znygiyahmdg5v234i1r0j958-nixos-system-laptop-20.03beta786.c6839e5ae8c.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nwa2m875znygiyahmdg5v234i1r0j958-nixos-system-laptop-20.03beta786.c6839e5ae8c.drv' failed
```

**Additional context**
Maybe it is a nvidia - kernel - version confilict. According to [Nvidia](https://nvidia.custhelp.com/app/answers/detail/a_id/3142/), Version 340.108 got support for linux kernel 5.4. But NixOS tries to install version 340.107.

**Metadata**
` - system: `"x86_64-linux"`
 - host os: `Linux 5.4.27, NixOS, 20.03beta786.c6839e5ae8c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta786.c6839e5ae8c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83492
