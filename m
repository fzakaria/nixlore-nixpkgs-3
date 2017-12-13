From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] amdgpu-pro: 17.10 -> 17.40
Date: Wed, 13 Dec 2017 06:47:18 +0000
Message-ID: <31644.c351299408@nixpkgs.nixlore.dev>
In-Reply-To: <31644@nixpkgs.nixlore.dev>
References: <31644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31644#issuecomment-351299408
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For linux 4.13.16, I get the following error:
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/7l6danxq2zzk8vpl7idpskkgwkx59w1q-firmware.drv
  /nix/store/j9wivagxbhva4yqvq8ajvp4h2ai3q21d-virtualbox-modules-5.1.26-4.13.16.drv
  /nix/store/asdmn0qcppkip9qyxbgypvkvcf0qvxyr-kernel-modules.drv
  /nix/store/jxip5572g3hj745r8vn09sjksxgnc84f-kernel-modules-shrunk.drv
  /nix/store/mhyy3p2x26g8kc7mw2x9r3i9giaxqn4d-stage-1-init.sh.drv
  /nix/store/b403abza0c5i4b30wmc0g8ky7vpmapvy-initrd.drv
  /nix/store/mhshfhjy8gy223j6nji18j609gk4skw0-amdgpu-pro-17.40-4.13.16.drv
  /nix/store/mkjrbw75ggl8hf55l2rxr0jj65rgd1ym-system-path.drv
  /nix/store/nhbppbhqw1ph5w9a36vvj90h5a5ddi4m-dbus-1.drv
  /nix/store/5iab18nc0rz8b35h5zz77hjzd979sgg6-unit-dbus.service.drv
  /nix/store/bkqsly5hp0y9pmr945641fsg8ymr8ai8-user-units.drv
  /nix/store/7z7lw1q3i49rk6srv5y1q31zj5p1mdr7-unit-polkit.service.drv
  /nix/store/fwmyjw0ylrxr31rdaxw9zdfk5k5as11p-unit-systemd-fsck-.service.drv
  /nix/store/mx1xkza9dkldbxd07s41z5h1bxgniw3r-system-units.drv
  /nix/store/yp0mg304j69lgzbs9b4hialvxld3vdf9-etc-nixos.conf.drv
  /nix/store/k02bnc76qf3yprskw25yw9qf9nnn7sl9-etc.drv
  /nix/store/4r52lrkn9lncpvc4dz3vaz317rj7zjkl-nixos-system-nixos-17.09.2356.cb751f9b1c3.drv
building path(s) ‘/nix/store/wlq50ams79lbh4zx1cjvyrbwrvsjfgw3-firmware’
building path(s) ‘/nix/store/7vhmpczrl5nydjql4mzyr7apfn9dn8g0-amdgpu-pro-17.40-4.13.16’
building path(s) ‘/nix/store/qnl823hacnfs4pbkqqcd6j1015zqwndw-virtualbox-modules-5.1.26-4.13.16’
unpacking sources
unpacking source archive /nix/store/2a68z40ys7lzxnk3ghdgha6kz4bvancd-virtualbox-5.1.26-modsrc
created 712 symlinks in user environment
building path(s) ‘/nix/store/bhxxlmaa66m3m4ds5r0kxrn6a78xrm16-etc-nixos.conf’
unpacking sources
unpacking source archive /nix/store/p25p4va8flaz9s3vcdib6mpkbfywbfvs-amdgpu-pro-17.40-492261.tar.xz
source root is virtualbox-5.1.26-modsrc
patching sources
configuring
no configure script, doing nothing
building
build flags: -j1 -l1 SHELL=/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash -C /nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/build INSTALL_MOD_PATH=\$\(out\) M=/tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc modules
make: Entering directory '/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/build'
source root is amdgpu-pro-17.40-492261
../amdgpu-pro-core_17.40-492261_all.deb
../amdgpu-pro-dkms_17.40-492261_all.deb
../ids-amdgpu-pro_1.0.0-492261_all.deb
../libgbm1-amdgpu-pro-base_17.40-492261_all.deb
../libgl1-amdgpu-pro-appprofiles_17.40-492261_all.deb
../llvm-amdgpu-pro-5.0-doc_5.0-492261_all.deb
../amdgpu-pro_17.40-492261_i386.deb
../clinfo-amdgpu-pro_17.40-492261_i386.deb
../gst-omx-amdgpu-pro_1.0.0.1-492261_i386.deb
../libdrm-amdgpu-pro-amdgpu1_2.4.82-492261_i386.deb
../libdrm-amdgpu-pro-dev_2.4.82-492261_i386.deb
../libdrm-amdgpu-pro-radeon1_2.4.82-492261_i386.deb
../libdrm-amdgpu-pro-utils_2.4.82-492261_i386.deb
../libdrm2-amdgpu-pro_2.4.82-492261_i386.deb
../libegl1-amdgpu-pro_17.40-492261_i386.deb
../libgbm1-amdgpu-pro-dev_17.40-492261_i386.deb
../libgbm1-amdgpu-pro_17.40-492261_i386.deb
../libgl1-amdgpu-pro-dri_17.40-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/linux/SUPDrv-linux.o
../libgl1-amdgpu-pro-ext_17.40-492261_i386.deb
../libgl1-amdgpu-pro-glx_17.40-492261_i386.deb
../libglamor-amdgpu-pro-dev_1.19.0-492261_i386.deb
../libgles2-amdgpu-pro_17.40-492261_i386.deb
../libllvm5.0-amdgpu-pro_5.0-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrvGip.o
../libopencl1-amdgpu-pro_17.40-492261_i386.deb
../libvdpau-amdgpu-pro_17.0.1-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrvSem.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPDrvTracer.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/SUPLibAll.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/alloc-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/initterm-r0drv.o
../llvm-amdgpu-pro-5.0-dev_5.0-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/memobj-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/mpnotification-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/powernotification-r0drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/assert-r0drv-linux.o
../llvm-amdgpu-pro-5.0-runtime_5.0-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/alloc-r0drv-linux.o
../llvm-amdgpu-pro-5.0_5.0-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/initterm-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/memuserkernel-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/mp-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/mpnotification-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/process-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/rtStrFormatKernelAddress-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semevent-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semeventmulti-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semfastmutex-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/semmutex-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/spinlock-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/thread-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/thread2-r0drv-linux.o
../llvm-amdgpu-pro-dev_5.0-492261_i386.deb
../llvm-amdgpu-pro-runtime_5.0-492261_i386.deb
../llvm-amdgpu-pro_5.0-492261_i386.deb
../mesa-amdgpu-pro-omx-drivers_17.0.1-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/threadctxhooks-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/time-r0drv-linux.o
../opencl-amdgpu-pro-icd_17.40-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/generic/semspinmutex-r0drv-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/alloc/alloc.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/checksum/crc32.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/checksum/ipv4.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/checksum/ipv6.o
../vulkan-amdgpu-pro_17.40-492261_i386.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/err/RTErrConvertFromErrno.o
../xserver-xorg-video-amdgpu-pro_1.3.99-492261_i386.deb
../xserver-xorg-video-glamoregl-amdgpu-pro_1.19.0-492261_i386.deb
../xserver-xorg-video-modesetting-amdgpu-pro_1.19.0-492261_i386.deb
../amdgpu-pro-lib32_17.40-492261_amd64.deb
../amdgpu-pro_17.40-492261_amd64.deb
../clinfo-amdgpu-pro_17.40-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/err/RTErrConvertToErrno.o
../gst-omx-amdgpu-pro_1.0.0.1-492261_amd64.deb
../hsa-ext-amdgpu-pro-finalize_1.1.6-492261_amd64.deb
../hsa-ext-amdgpu-pro-image_1.1.6-492261_amd64.deb
../hsa-runtime-tools-amdgpu-pro-dev_1.1.6-492261_amd64.deb
../hsa-runtime-tools-amdgpu-pro_1.1.6-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/log.o
../libdrm-amdgpu-pro-amdgpu1_2.4.82-492261_amd64.deb
../libdrm-amdgpu-pro-dev_2.4.82-492261_amd64.deb
../libdrm-amdgpu-pro-radeon1_2.4.82-492261_amd64.deb
../libdrm-amdgpu-pro-utils_2.4.82-492261_amd64.deb
../libdrm2-amdgpu-pro_2.4.82-492261_amd64.deb
../libegl1-amdgpu-pro_17.40-492261_amd64.deb
../libgbm1-amdgpu-pro-dev_17.40-492261_amd64.deb
../libgbm1-amdgpu-pro_17.40-492261_amd64.deb
../libgl1-amdgpu-pro-dri_17.40-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logellipsis.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logrel.o
../libgl1-amdgpu-pro-ext_17.40-492261_amd64.deb
../libgl1-amdgpu-pro-glx_17.40-492261_amd64.deb
../libglamor-amdgpu-pro-dev_1.19.0-492261_amd64.deb
../libgles2-amdgpu-pro_17.40-492261_amd64.deb
../libllvm5.0-amdgpu-pro_5.0-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logrelellipsis.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logcom.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/log/logformat.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg1Weak.o
../libopencl1-amdgpu-pro_17.40-492261_amd64.deb
../libvdpau-amdgpu-pro_17.0.1-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2Add.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2AddWeak.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2AddWeakV.o
../llvm-amdgpu-pro-5.0-dev_5.0-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2Weak.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/RTAssertMsg2WeakV.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/assert.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/handletable.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/handletablectx.o
../llvm-amdgpu-pro-5.0-runtime_5.0-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/misc/thread.o
../llvm-amdgpu-pro-5.0_5.0-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrCopy.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrCopyEx.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrCopyP.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrNCmp.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/RTStrNLen.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/stringalloc.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strformat.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strformatrt.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strformattype.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strprintf.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/string/strtonum.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/table/avlpv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/time/time.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/RTLogWriteDebugger-r0drv-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTAssertShouldPanic-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTLogWriteStdErr-stub-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTLogWriteStdOut-stub-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTLogWriteUser-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTMpGetArraySize-generic.o
../llvm-amdgpu-pro-dev_5.0-492261_amd64.deb
../llvm-amdgpu-pro-runtime_5.0-492261_amd64.deb
../llvm-amdgpu-pro_5.0-492261_amd64.deb
../mesa-amdgpu-pro-omx-drivers_17.0.1-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTMpGetCoreCount-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventWait-2-ex-generic.o
../opencl-amdgpu-pro-icd_17.40-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventWaitNoResume-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventMultiWait-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTSemEventMultiWaitNoResume-2-ex-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/RTTimerCreate-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/errvars-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/mppresent-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/generic/uuid-generic.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/VBox/log-vbox.o
../rocm-amdgpu-pro-icd_17.40-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/common/alloc/heapsimple.o
  LD [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/vboxdrv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetadp/linux/VBoxNetAdp-linux.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetadp/VBoxNetAdp.o
  LD [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetadp/vboxnetadp.o
../rocm-amdgpu-pro-opencl-dev_17.40-492261_amd64.deb
../rocm-amdgpu-pro-opencl_17.40-492261_amd64.deb
../rocm-amdgpu-pro_17.40-492261_amd64.deb
../rocr-amdgpu-pro-dev_1.1.6-492261_amd64.deb
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o
../rocr-amdgpu-pro_1.1.6-492261_amd64.deb
../roct-amdgpu-pro-dev_1.0.6-492261_amd64.deb
../roct-amdgpu-pro_1.0.6-492261_amd64.deb
../vulkan-amdgpu-pro_17.40-492261_amd64.deb
../xserver-xorg-video-amdgpu-pro_1.3.99-492261_amd64.deb
../xserver-xorg-video-glamoregl-amdgpu-pro_1.19.0-492261_amd64.deb
../xserver-xorg-video-modesetting-amdgpu-pro_1.19.0-492261_amd64.deb
setting SOURCE_DATE_EPOCH to timestamp 1508371835 of file ./usr/share/doc/amdgpu-pro/changelog.Debian.gz
patching sources
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261 /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root
/nix/store/wgi0y6m6fqxy0pxyazvhbm3wg5qp51qx-0001-disable-firmware-copy.patch
patching file pre-build.sh
Hunk #1 succeeded at 38 (offset 3 lines).
/nix/store/p7k1mfkw7y5h03qliv3wf8cfylvb889p-0002-linux-4.9-fixes.patch
patching file amd/display/amdgpu_dm/amdgpu_dm.c
Hunk #1 succeeded at 3283 (offset 1563 lines).
Hunk #2 succeeded at 3370 (offset 1600 lines).
/nix/store/pbxxxq47z75ja0njfv9vsr897ggrgc9m-0003-Change-seq_printf-format-for-64-bit-context.patch
patching file amd/amdgpu/amdgpu_sa.c
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root
configuring
no configure script, doing nothing
building
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261 /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root
patching script interpreter paths in pre-build.sh
pre-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root
build flags: -j1 -l1 SHELL=/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash -C /nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/build modules M=/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261
make: Entering directory '/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/build'
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/VBoxNetFlt.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/SUPR0IdcClient.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/SUPR0IdcClientComponent.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/linux/SUPR0IdcClient-linux.o
  LD [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxnetflt/vboxnetflt.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxpci/linux/VBoxPci-linux.o
  CC [M]  /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxpci/VBoxPci.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxpci/SUPR0IdcClient.o
In file included from /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6:0,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h: In function 'kcl_drm_calc_vbltimestamp_from_scanoutpos':
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:332:9: error: too many arguments to function 'drm_calc_vbltimestamp_from_scanoutpos'
  return drm_calc_vbltimestamp_from_scanoutpos(dev, pipe, max_error, vblank_time,
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/source/include/drm/drmP.h:83:0,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:6,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6,
                 from <command-line>:0:
/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/source/include/drm/drm_vblank.h:174:6: note: declared here
 bool drm_calc_vbltimestamp_from_scanoutpos(struct drm_device *dev,
      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxpci/SUPR0IdcClientComponent.o
  CC [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxpci/linux/SUPR0IdcClient-linux.o
In file included from /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:14:0,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_reservation.h: In function 'kcl_reservation_object_copy_fences':
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_reservation.h:95:9: error: implicit declaration of function 'reservation_object_copy_fences' [-Werror=implicit-function-declaration]
  return reservation_object_copy_fences(dst, src);
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  LD [M]  /tmp/nix-build-virtualbox-modules-5.1.26-4.13.16.drv-0/virtualbox-5.1.26-modsrc/vboxpci/vboxpci.o
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c: At top level:
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:814:26: warning: initialization from incompatible pointer type [-Wincompatible-pointer-types]
  .get_vblank_timestamp = kcl_amdgpu_get_vblank_timestamp_kms,
                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:814:26: note: (near initialization for 'kms_driver.get_vblank_timestamp')
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:815:26: warning: initialization from incompatible pointer type [-Wincompatible-pointer-types]
  .get_scanout_position = kcl_amdgpu_get_crtc_scanoutpos,
                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:815:26: note: (near initialization for 'kms_driver.get_scanout_position')
cc1: all warnings being treated as errors
make[4]: *** [/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/source/scripts/Makefile.build:303: /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.o] Error 1
make[3]: *** [/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/source/scripts/Makefile.build:561: /tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu] Error 2
make[2]: *** [/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/source/Makefile:1512: _module_/tmp/nix-build-amdgpu-pro-17.40-4.13.16.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261] Error 2
make[1]: *** [Makefile:145: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/xf1z21nvzz002frndchbs928a79h63fn-linux-4.13.16-dev/lib/modules/4.13.16/build'
builder for ‘/nix/store/mhshfhjy8gy223j6nji18j609gk4skw0-amdgpu-pro-17.40-4.13.16.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/mkjrbw75ggl8hf55l2rxr0jj65rgd1ym-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4r52lrkn9lncpvc4dz3vaz317rj7zjkl-nixos-system-nixos-17.09.2356.cb751f9b1c3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4r52lrkn9lncpvc4dz3vaz317rj7zjkl-nixos-system-nixos-17.09.2356.cb751f9b1c3.drv’ failed
```
