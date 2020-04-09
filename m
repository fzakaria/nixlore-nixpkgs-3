From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [VirtualBox][Upstream] host/kmod compilation issues on 20.03pre with latest linux kernel
Date: Thu, 09 Apr 2020 02:32:15 +0000
Message-ID: <84768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84768
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
VirtualBox host/kmod fails to compile

**To Reproduce**
On nixos-20.03pre with the following configuration:

`boot.kernelPackages = pkgs.linuxPackages_latest;`

and

`virtualisation.virtualbox.host.enable = true;`

**Exact Log**

```
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetflt/VBoxNetFlt.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetflt/SUPR0IdcClient.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetflt/SUPR0IdcClientComponent.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetflt/linux/SUPR0IdcClient-linux.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxpci/linux/VBoxPci-linux.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxpci/VBoxPci.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxpci/SUPR0IdcClient.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxpci/SUPR0IdcClientComponent.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxpci/linux/SUPR0IdcClient-linux.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetadp/linux/VBoxNetAdp-linux.o
  CC [M]  /build/virtualbox-6.0.14-modsrc/vboxnetadp/VBoxNetAdp.o
  LD [M]  /build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.o
  Building modules, stage 2.
  MODPOST 1 modules
  LD [M]  /build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.o
  Building modules, stage 2.
  MODPOST 1 modules
ERROR: "VBoxHost_RTStrPrintf" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTErrConvertToErrno" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTErrConvertFromErrno" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTLogLoggerEx" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTLogRelGetDefaultInstanceEx" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTStrToUInt32" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTR0Term" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
ERROR: "VBoxHost_RTR0Init" [/build/virtualbox-6.0.14-modsrc/vboxnetadp/vboxnetadp.ko] undefined!
make[4]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/scripts/Makefile.modpost:94: __modpost] Error 1
make[3]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/Makefile:1607: modules] Error 2
make[2]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/Makefile:179: sub-make] Error 2
make[2]: Leaving directory '/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/build'
make[1]: *** [/build/virtualbox-6.0.14-modsrc/vboxnetadp/Makefile-footer.gmk:111: vboxnetadp] Error 2
make[1]: Leaving directory '/build/virtualbox-6.0.14-modsrc/vboxnetadp'
make: *** [Makefile:74: vboxnetadp] Error 1
make: *** Waiting for unfinished jobs....
ERROR: "VBoxHost_RTStrPrintf" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTErrConvertToErrno" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTUuidFromStr" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTMemAllocZTag" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTErrConvertFromErrno" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTLogLoggerEx" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTSpinlockDestroy" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTUuidCompareStr" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexRequest" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTLogRelGetDefaultInstanceEx" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexRelease" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTR0Term" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTMemFree" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
building '/nix/store/9spmdmmpb99m117lhp1hggfb3ca8i717-passwd.pam.drv'...
building '/nix/store/0mpg0jrncsclkdkaja8z7744gh5blly7-polkit-1.pam.drv'...
building '/nix/store/3ya1rvwi4m20skd15m0cv7ga0x2rga63-runuser-l.pam.drv'...
building '/nix/store/klblqq000ilydlkhqw2azdf1ljrpmxwh-su.pam.drv'...
building '/nix/store/b9qm0byfgm2glsjkh29wl2bydpxp5fpj-sudo.pam.drv'...
building '/nix/store/ib5cgvwl09yhpb0jxvjcmzm721f7bjvv-systemd-user.pam.drv'...
building '/nix/store/584bgx2iiq4694r3p1ygrx23y16b2anb-unit-dbus.service.drv'...
building '/nix/store/b0mgl7hww6frv3dgd84bb051bl2h3rpf-unit-dbus.service.drv'...
building '/nix/store/0dka2y14j329x78hv7ff5i1z5r2pbdhs-unit-emacs.service.drv'...
building '/nix/store/lj9a9z50474w3hrnp97bglq9qgddp7yv-useradd.pam.drv'...
building '/nix/store/8xbjiqkwk9pixn4cmi5avd8rx3qja995-userdel.pam.drv'...
building '/nix/store/k1i2md2mvpk9m9smmdcfmmj5mdypjcg4-usermod.pam.drv'...
building '/nix/store/ljzwqkrjy0p9rl5hlbzg4jwm243iafv2-vlock.pam.drv'...
building '/nix/store/ykd13plarh0jzq7ql3vwhqy2nf3bn14z-xlock.pam.drv'...
ERROR: "VBoxHost_RTSemFastMutexDestroy" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexCreate" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTR0Init" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "SUPDrvLinuxIDC" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
ERROR: "VBoxHost_RTSpinlockCreate" [/build/virtualbox-6.0.14-modsrc/vboxpci/vboxpci.ko] undefined!
make[4]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/scripts/Makefile.modpost:94: __modpost] Error 1
make[3]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/Makefile:1607: modules] Error 2
make[2]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/Makefile:179: sub-make] Error 2
make[2]: Leaving directory '/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/build'
make[1]: *** [/build/virtualbox-6.0.14-modsrc/vboxpci/Makefile-footer.gmk:111: vboxpci] Error 2
make[1]: Leaving directory '/build/virtualbox-6.0.14-modsrc/vboxpci'
make: *** [Makefile:85: vboxpci] Error 1
  LD [M]  /build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.o
  Building modules, stage 2.
  MODPOST 1 modules
ERROR: "VBoxHost_RTErrConvertToErrno" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTUuidFromStr" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTErrConvertFromErrno" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTLogLoggerEx" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTNetIPv6PseudoChecksumEx" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSpinlockDestroy" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTUuidCompareStr" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemEventCreate" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexRequest" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTLogRelGetDefaultInstanceEx" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemEventSignal" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTMemAllocTag" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemEventWait" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTNetIPv4PseudoChecksum" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTNetIPv4FinalizeChecksum" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexRelease" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSpinlockAcquire" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTR0Term" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTMemFree" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTTimeNanoTS" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemEventDestroy" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTThreadPreemptIsEnabled" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSpinlockRelease" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexDestroy" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTMemAllocZVarTag" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSemFastMutexCreate" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
building '/nix/store/m9p5yyy295sr5ams35bxx18m2j0rypsy-xscreensaver.pam.drv'...
building '/nix/store/rhh402v5phwf26k83schnr8lblyh8idl-system-units.drv'...
building '/nix/store/h23bvpb3k6mzdpy3xch5cy7yi32bkaiz-user-units.drv'...
ERROR: "VBoxHost_RTR0Init" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "SUPDrvLinuxIDC" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTSpinlockCreate" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
ERROR: "VBoxHost_RTNetIPv4HdrChecksum" [/build/virtualbox-6.0.14-modsrc/vboxnetflt/vboxnetflt.ko] undefined!
make[4]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/scripts/Makefile.modpost:94: __modpost] Error 1
make[3]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/Makefile:1607: modules] Error 2
make[2]: *** [/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/source/Makefile:179: sub-make] Error 2
make[2]: Leaving directory '/nix/store/yk3580wkgzxv8yrym4vygcwvxxgydwjy-linux-5.5.15-dev/lib/modules/5.5.15/build'
make[1]: *** [/build/virtualbox-6.0.14-modsrc/vboxnetflt/Makefile-footer.gmk:111: vboxnetflt] Error 2
make[1]: Leaving directory '/build/virtualbox-6.0.14-modsrc/vboxnetflt'
make: *** [Makefile:63: vboxnetflt] Error 1
builder for '/nix/store/jqqyy9lgjpsia2rqhpwfya7xahi8wm0z-virtualbox-modules-6.0.14-5.5.15.drv' failed with exit code 2
cannot build derivation '/nix/store/341fcbaar7q8ijr4jh4p94hncq3aq93v-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q6gb640ix7wbks6xcff4rr59lpz7d8fn-linux-5.5.15-modules.drv': 1 dependencies couldn't be built
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.15, NixOS, 20.03beta1155.29eddfc36d7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta1155.29eddfc36d7"`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - linuxPackages_latest
 - linuxPackages_latest.virtualbox
 - linuxPackages.virtualbox
# a list of nixos modules affected by the problem
module:

```

Upstream tracker:
 - https://www.virtualbox.org/ticket/19241

Related to this issue:
 - https://bugs.gentoo.org/706800
 - https://bugs.gentoo.org/715726 [Patch available]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84768
