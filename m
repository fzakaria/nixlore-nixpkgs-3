From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox-modules-5.1.26-4.14.3 fail to build on 17.09
Date: Sun, 10 Dec 2017 11:48:18 +0000
Message-ID: <32537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32537
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The latest commit built by hydra for release-17.09 (`fa46fcad1f4`) fails to build virtualbox modules.
Nixpkgs commit `de7eae5d1f3` is OK though.

### Steps to reproduce
in your `configuration.nix`, set at least:
```
boot.kernelPackages = pkgs.linuxPackages_latest; # may fix the GPU hang bug
virtualisation = {
  virtualbox.host = {
    enable = true;
    headless = false;
  };
};
```

1. clone nixpkgs in ~/nixpkgs
2. cd ~/nixpkgs && git checkout de7eae5d1f3
3. nix-rebuild -I nixpkgs=~/nixpkgs test works
4. cd ~/nixpkgs && git checkout fa46fcad1f4
5. nix-rebuild -I nixpkgs=~/nixpkgs test fails with the following error (see after)


Here's the log:
```
building the system configuration...
these derivations will be built:
  /nix/store/3dfp00ki7ynhakssffgv7931qdc521qp-virtualbox-modules-5.1.26-4.14.3.drv
  /nix/store/rqarxc6nwyaz71912dgwh625mspb057d-kernel-modules.drv
  /nix/store/s8vbzcyqi41899nlq507xfjng3cpzhdh-kernel-modules-shrunk.drv
  /nix/store/i47hs385ayvnml9fc1ycbyq3af7xza5d-stage-1-init.sh.drv
  /nix/store/r5sm85dsljz6iyk8aq8d5d0jm6sgyh7x-initrd.drv
  /nix/store/4wmfw893mg4kjfqwxlkadz51i5j1alp4-nixos-system-sam-17.09.git.fa46fca.drv
building path(s) ‘/nix/store/v26z74xkf7sjc076g7q2nrv8610hinnn-virtualbox-modules-5.1.26-4.14.3’
unpacking sources
unpacking source archive /nix/store/9zvg5myl7qw69i7cnnxjnanfjy2mlmqg-virtualbox-5.1.26-modsrc
source root is virtualbox-5.1.26-modsrc
patching sources
configuring
no configure script, doing nothing
building
build flags: -j1 -l1 SHELL=/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash -C /nix/store/1wp026ym0qsb4d703p39rqaszc6pzhn9-linux-4.14.3-dev/lib/modules/4.14.3/build INSTALL_MOD_PATH=\$\(out\) M=/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc modules
make: Entering directory '/nix/store/1wp026ym0qsb4d703p39rqaszc6pzhn9-linux-4.14.3-dev/lib/modules/4.14.3/build'
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/linux/SUPDrv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrvGip.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrvSem.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrvTracer.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPLibAll.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/alloc-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/initterm-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/memobj-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/mpnotification-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/powernotification-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/assert-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/alloc-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/initterm-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/memuserkernel-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/mp-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/mpnotification-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/process-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/rtStrFormatKernelAddress-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semevent-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semeventmulti-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semfastmutex-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semmutex-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/spinlock-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/thread-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/thread2-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/threadctxhooks-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/time-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/generic/semspinmutex-r0drv-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/alloc/alloc.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/checksum/crc32.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/checksum/ipv4.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/checksum/ipv6.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/err/RTErrConvertFromErrno.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/err/RTErrConvertToErrno.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/log.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logellipsis.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logrel.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logrelellipsis.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logcom.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logformat.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg1Weak.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2Add.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2AddWeak.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2AddWeakV.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2Weak.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2WeakV.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/assert.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/handletable.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/handletablectx.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/thread.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrCopy.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrCopyEx.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrCopyP.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrNCmp.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrNLen.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/stringalloc.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strformat.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strformatrt.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strformattype.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strprintf.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strtonum.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/table/avlpv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/time/time.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/RTLogWriteDebugger-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTAssertShouldPanic-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTLogWriteStdErr-stub-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTLogWriteStdOut-stub-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTLogWriteUser-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTMpGetArraySize-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTMpGetCoreCount-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventWait-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventWaitNoResume-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventMultiWait-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventMultiWaitNoResume-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTTimerCreate-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/errvars-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/mppresent-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/uuid-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/VBox/log-vbox.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/alloc/heapsimple.o
  LD [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/vboxdrv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetadp/linux/VBoxNetAdp-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetadp/VBoxNetAdp.o
  LD [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetadp/vboxnetadp.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxSkBufFromSG':
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:726:24: error: 'SKB_GSO_UDP' undeclared (first use in this function)
             fGsoType = SKB_GSO_UDP;
                        ^~~~~~~~~~~
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:726:24: note: each undeclared identifier is reported only once for each function it appears in
In file included from /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/include/iprt/types.h:29:0,
                 from /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/r0drv/linux/the-linux-kernel.h:34,
                 from /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:24:
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxCanForwardAsGso':
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1112:53: error: 'SKB_GSO_UDP' undeclared (first use in this function)
     if (RT_UNLIKELY( skb_shinfo(pSkb)->gso_type & ~(SKB_GSO_UDP | SKB_GSO_DODGY | SKB_GSO_TCPV6 | SKB_GSO_TCPV4) ))
                                                     ^
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/include/iprt/cdefs.h:1612:53: note: in definition of macro 'RT_UNLIKELY'
 #  define RT_UNLIKELY(expr)     __builtin_expect(!!(expr), 0)
                                                     ^~~~
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxForwardToIntNet':
/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1405:47: error: 'SKB_GSO_UDP' undeclared (first use in this function)
         if (   (skb_shinfo(pBuf)->gso_type & (SKB_GSO_UDP | SKB_GSO_TCPV6 | SKB_GSO_TCPV4))
                                               ^~~~~~~~~~~
make[4]: *** [/nix/store/1wp026ym0qsb4d703p39rqaszc6pzhn9-linux-4.14.3-dev/lib/modules/4.14.3/source/scripts/Makefile.build:315: /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o] Error 1
make[3]: *** [/nix/store/1wp026ym0qsb4d703p39rqaszc6pzhn9-linux-4.14.3-dev/lib/modules/4.14.3/source/scripts/Makefile.build:573: /tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt] Error 2
make[2]: *** [/nix/store/1wp026ym0qsb4d703p39rqaszc6pzhn9-linux-4.14.3-dev/lib/modules/4.14.3/source/Makefile:1503: _module_/tmp/nix-build-virtualbox-modules-5.1.26-4.14.3.drv-0/virtualbox-5.1.26-modsrc] Error 2
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/1wp026ym0qsb4d703p39rqaszc6pzhn9-linux-4.14.3-dev/lib/modules/4.14.3/build'
builder for ‘/nix/store/3dfp00ki7ynhakssffgv7931qdc521qp-virtualbox-modules-5.1.26-4.14.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/rqarxc6nwyaz71912dgwh625mspb057d-kernel-modules.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/s8vbzcyqi41899nlq507xfjng3cpzhdh-kernel-modules-shrunk.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/i47hs385ayvnml9fc1ycbyq3af7xza5d-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r5sm85dsljz6iyk8aq8d5d0jm6sgyh7x-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4wmfw893mg4kjfqwxlkadz51i5j1alp4-nixos-system-sam-17.09.git.fa46fca.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/4wmfw893mg4kjfqwxlkadz51i5j1alp4-nixos-system-sam-17.09.git.fa46fca.drv’ failed
```

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.16, NixOS, 17.09.git.de7eae5 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2335.fa46fcad1f4"`
 - channels(eeva): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32537
