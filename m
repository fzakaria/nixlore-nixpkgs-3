From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The package amdgpu-pro is packaged for any kernel version even though kernel version is fixed
Date: Sat, 28 Mar 2020 18:55:35 +0000
Message-ID: <79562.c605503841@nixpkgs.nixlore.dev>
In-Reply-To: <79562@nixpkgs.nixlore.dev>
References: <79562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79562#issuecomment-605503841
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a bunch! I started fiddling with this a bit, based on the other PR. First off, NixOS nightly doesn't package kernel 5.3 anymore, so I based this on 5.4. I got as far as bumping the version and adjusting some of the paths, but for one reason or the other it continues to fail.

Sadly I don't have any more time to work on this today. You can find my current state at https://github.com/killercup/nixpkgs/tree/feature/amdgpu-pro-20.10 and the build log below.

Build log
```console
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/13iikcw73fqd848kalgyr4pmpx89qfxc-amdgpu-pro-20.10-5.4.28.drv
  /nix/store/4wr455ydf1qk7mpig0hs64bj59fsh62l-firmware.drv
  /nix/store/rg31b8apc0w7lnng5c5fhp4pfszliqps-zfs-kernel-0.8.3-5.4.28.drv
  /nix/store/7mvs585bz36v52i61r6yiqv73l3azr1f-kernel-modules.drv
  /nix/store/9khjnnmgsm69mjqkdmf5mhp1x657crgp-amdgpu-pro-20.10.drv
  /nix/store/lz4wz8h3725xwlschywb0inf3mx1lcjq-xserver.conf.drv
  /nix/store/8y408zh3gbmkwkkpdvpzbnbi4cf0zkdq-unit-display-manager.service.drv
  /nix/store/9bpz9vlac6gz171pqxs72j09jx8sl5pl-system-units.drv
  /nix/store/fj6vibcmj4adsd57l7kzzqvv092kj5bj-etc-nixos.conf.drv
  /nix/store/255v9j9cm7phf0l8iq53d3dd8s9g3k9k-opengl-drivers-32bit.drv
  /nix/store/w9vbqcy361baiz3zwdzymr12y73bj43n-opengl-drivers.drv
  /nix/store/g8p49kvfx43wzx4sizh2ny2pk84blzqs-etc-nixos.conf.drv
  /nix/store/hnr5p1w927rwsc665ag2k5as7f4my0n3-etc.drv
  /nix/store/ncmxvvxjf6ms1svn7jvscr4h61xr3mr4-linux-5.4.28-modules.drv
  /nix/store/8irjx643jwf5qfia6qsabzwahqircgjb-linux-5.4.28-modules-shrunk.drv
  /nix/store/zd6y1l8r7vw1j2sj3xwv5axhbsanaqhg-stage-1-init.sh.drv
  /nix/store/xgh46jrqrpni3gnwk06hnjgd5sxbvvj5-initrd-linux-5.4.28.drv
  /nix/store/248c0vn75dkfwyaag3l2qma7sgam58mb-nixos-system-ph-ws-20.09.git.1c8a4ad8852M.drv
building '/nix/store/13iikcw73fqd848kalgyr4pmpx89qfxc-amdgpu-pro-20.10-5.4.28.drv'...
building '/nix/store/9khjnnmgsm69mjqkdmf5mhp1x657crgp-amdgpu-pro-20.10.drv'...
building '/nix/store/rg31b8apc0w7lnng5c5fhp4pfszliqps-zfs-kernel-0.8.3-5.4.28.drv'...
unpacking sources
unpacking source archive /nix/store/fv2007cy2i88hj9jcf6v0341ryvk8jnb-amdgpu-pro-20.10-1028677-ubuntu-18.04.tar.xz
unpacking sources
unpacking source archive /nix/store/fv2007cy2i88hj9jcf6v0341ryvk8jnb-amdgpu-pro-20.10-1028677-ubuntu-18.04.tar.xz
unpacking sources
unpacking source archive /nix/store/pp74m157i6p5y32fvm8m3fq6y7kyhvqg-source
source root is source
patching sources
patching script interpreter paths in scripts
scripts/dkms.postbuild: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/commitcheck.sh: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
scripts/paxcheck.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/make_gitrev.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/enum-extract.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ch582glklkdav50j0rrslkimm7i1zy7z-perl-5.30.1/bin/perl -w"
scripts/zol2zfs-patch.sed: interpreter directive changed from "/bin/sed -f" to "/nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin/sed -f"
scripts/zfs2zol-patch.sed: interpreter directive changed from "/bin/sed -f" to "/nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin/sed -f"
scripts/zfs-tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
scripts/kmodtool: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
scripts/dkms.mkconf: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/zimport.sh: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
scripts/zloop.sh: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
scripts/man-dates.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/zfs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/zfs-helpers.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
scripts/cstyle.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ch582glklkdav50j0rrslkimm7i1zy7z-perl-5.30.1/bin/perl"
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
source root is amdgpu-pro-20.10-1028677-ubuntu-18.04
../amdgpu-core_20.10-1028677_all.deb
../amdgpu-dkms-firmware_5.4.7.33-1028677_all.deb
source root is amdgpu-pro-20.10-1028677-ubuntu-18.04
../amdgpu-core_20.10-1028677_all.deb
../amdgpu-dkms-firmware_5.4.7.33-1028677_all.deb
../amdgpu-dkms_5.4.7.33-1028677_all.deb
../amdgpu-dkms_5.4.7.33-1028677_all.deb
autoreconf: running: aclocal --force -I config
../amdgpu-doc_20.10-1028677_all.deb
../amdgpu-pro-core_20.10-1028677_all.deb
../amdgpu-pro-pin_20.10-1028677_all.deb
../libdrm-amdgpu-common_1.0.0-1028677_all.deb
../libgl1-amdgpu-pro-appprofiles_20.10-1028677_all.deb
../clinfo-amdgpu-pro_20.10-1028677_i386.deb
../gst-omx-amdgpu_1.0.0.1-1028677_i386.deb
../libdrm-amdgpu-amdgpu1_2.4.100-1028677_i386.deb
../libdrm-amdgpu-dev_2.4.100-1028677_i386.deb
../libdrm-amdgpu-radeon1_2.4.100-1028677_i386.deb
../libdrm-amdgpu-utils_2.4.100-1028677_i386.deb
../libdrm2-amdgpu_2.4.100-1028677_i386.deb
../libegl1-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libegl1-amdgpu-mesa-drivers_19.3.4-1028677_i386.deb
../libegl1-amdgpu-mesa_19.3.4-1028677_i386.deb
../libegl1-amdgpu-pro_20.10-1028677_i386.deb
../libgbm-amdgpu-dev_19.3.4-1028677_i386.deb
../libgbm1-amdgpu_19.3.4-1028677_i386.deb
../libgl1-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libgl1-amdgpu-mesa-dri_19.3.4-1028677_i386.deb
../amdgpu-doc_20.10-1028677_all.deb
../amdgpu-pro-core_20.10-1028677_all.deb
../amdgpu-pro-pin_20.10-1028677_all.deb
../libdrm-amdgpu-common_1.0.0-1028677_all.deb
../libgl1-amdgpu-pro-appprofiles_20.10-1028677_all.deb
../clinfo-amdgpu-pro_20.10-1028677_i386.deb
../gst-omx-amdgpu_1.0.0.1-1028677_i386.deb
../libdrm-amdgpu-amdgpu1_2.4.100-1028677_i386.deb
../libdrm-amdgpu-dev_2.4.100-1028677_i386.deb
../libdrm-amdgpu-radeon1_2.4.100-1028677_i386.deb
../libdrm-amdgpu-utils_2.4.100-1028677_i386.deb
../libdrm2-amdgpu_2.4.100-1028677_i386.deb
../libegl1-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libegl1-amdgpu-mesa-drivers_19.3.4-1028677_i386.deb
../libegl1-amdgpu-mesa_19.3.4-1028677_i386.deb
../libegl1-amdgpu-pro_20.10-1028677_i386.deb
../libgbm-amdgpu-dev_19.3.4-1028677_i386.deb
../libgbm1-amdgpu_19.3.4-1028677_i386.deb
../libgl1-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libgl1-amdgpu-mesa-dri_19.3.4-1028677_i386.deb
../libgl1-amdgpu-mesa-glx_19.3.4-1028677_i386.deb
../libgl1-amdgpu-pro-dri_20.10-1028677_i386.deb
../libgl1-amdgpu-mesa-glx_19.3.4-1028677_i386.deb
../libgl1-amdgpu-pro-dri_20.10-1028677_i386.deb
../libgl1-amdgpu-pro-ext-hwe_20.10-1028677_i386.deb
../libgl1-amdgpu-pro-ext_20.10-1028677_i386.deb
../libgl1-amdgpu-pro-glx_20.10-1028677_i386.deb
../libglapi-amdgpu-mesa_19.3.4-1028677_i386.deb
../libglapi1-amdgpu-pro_20.10-1028677_i386.deb
../libgles1-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libgles1-amdgpu-mesa_19.3.4-1028677_i386.deb
../libgles2-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libgles2-amdgpu-mesa_19.3.4-1028677_i386.deb
../libgles2-amdgpu-pro_20.10-1028677_i386.deb
../libllvm9.0-amdgpu_9.0-1028677_i386.deb
../libgl1-amdgpu-pro-ext-hwe_20.10-1028677_i386.deb
../libgl1-amdgpu-pro-ext_20.10-1028677_i386.deb
../libgl1-amdgpu-pro-glx_20.10-1028677_i386.deb
../libglapi-amdgpu-mesa_19.3.4-1028677_i386.deb
../libglapi1-amdgpu-pro_20.10-1028677_i386.deb
../libgles1-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libgles1-amdgpu-mesa_19.3.4-1028677_i386.deb
../libgles2-amdgpu-mesa-dev_19.3.4-1028677_i386.deb
../libgles2-amdgpu-mesa_19.3.4-1028677_i386.deb
../libgles2-amdgpu-pro_20.10-1028677_i386.deb
../libllvm9.0-amdgpu_9.0-1028677_i386.deb
../libopencl1-amdgpu-pro_20.10-1028677_i386.deb
../libosmesa6-amdgpu-dev_19.3.4-1028677_i386.deb
../libosmesa6-amdgpu_19.3.4-1028677_i386.deb
../libxatracker-amdgpu-dev_19.3.4-1028677_i386.deb
../libxatracker2-amdgpu_19.3.4-1028677_i386.deb
../llvm-amdgpu-9.0-dev_9.0-1028677_i386.deb
autoreconf: configure.ac: tracing
../libopencl1-amdgpu-pro_20.10-1028677_i386.deb
../libosmesa6-amdgpu-dev_19.3.4-1028677_i386.deb
../libosmesa6-amdgpu_19.3.4-1028677_i386.deb
../libxatracker-amdgpu-dev_19.3.4-1028677_i386.deb
../libxatracker2-amdgpu_19.3.4-1028677_i386.deb
../llvm-amdgpu-9.0-dev_9.0-1028677_i386.deb
autoreconf: configure.ac: AM_GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSION
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'config'.
libtoolize: copying file 'config/libtool.m4'
libtoolize: copying file 'config/ltoptions.m4'
../llvm-amdgpu-9.0-runtime_9.0-1028677_i386.deb
../llvm-amdgpu-9.0_9.0-1028677_i386.deb
libtoolize: copying file 'config/ltsugar.m4'
libtoolize: copying file 'config/ltversion.m4'
../llvm-amdgpu-dev_9.0-1028677_i386.deb
../llvm-amdgpu-runtime_9.0-1028677_i386.deb
../llvm-amdgpu_9.0-1028677_i386.deb
../mesa-amdgpu-common-dev_19.3.4-1028677_i386.deb
libtoolize: copying file 'config/lt~obsolete.m4'
../mesa-amdgpu-omx-drivers_19.3.4-1028677_i386.deb
../mesa-amdgpu-va-drivers_19.3.4-1028677_i386.deb
../mesa-amdgpu-vdpau-drivers_19.3.4-1028677_i386.deb
../opencl-orca-amdgpu-pro-icd_20.10-1028677_i386.deb
../llvm-amdgpu-9.0-runtime_9.0-1028677_i386.deb
../llvm-amdgpu-9.0_9.0-1028677_i386.deb
../llvm-amdgpu-dev_9.0-1028677_i386.deb
../llvm-amdgpu-runtime_9.0-1028677_i386.deb
../llvm-amdgpu_9.0-1028677_i386.deb
../mesa-amdgpu-common-dev_19.3.4-1028677_i386.deb
../mesa-amdgpu-omx-drivers_19.3.4-1028677_i386.deb
../mesa-amdgpu-va-drivers_19.3.4-1028677_i386.deb
../mesa-amdgpu-vdpau-drivers_19.3.4-1028677_i386.deb
../opencl-orca-amdgpu-pro-icd_20.10-1028677_i386.deb
../vulkan-amdgpu-pro_20.10-1028677_i386.deb
../vulkan-amdgpu_20.10-1028677_i386.deb
autoreconf: running: /nix/store/542b8lqvvn2ixy25kcm43i2i3bhl4cdg-autoconf-2.69/bin/autoconf --force
../amdgpu-hwe_20.10-1028677_amd64.deb
../amdgpu-lib-hwe_20.10-1028677_amd64.deb
../amdgpu-lib32_20.10-1028677_amd64.deb
../amdgpu-lib_20.10-1028677_amd64.deb
../amdgpu-pro-hwe_20.10-1028677_amd64.deb
../amdgpu-pro-lib32_20.10-1028677_amd64.deb
../amdgpu-pro_20.10-1028677_amd64.deb
../amdgpu_20.10-1028677_amd64.deb
../amf-amdgpu-pro_20.10-1028677_amd64.deb
../clinfo-amdgpu-pro_20.10-1028677_amd64.deb
../glamor-amdgpu-dev_1.19.0-1028677_amd64.deb
../glamor-amdgpu_1.19.0-1028677_amd64.deb
../gst-omx-amdgpu_1.0.0.1-1028677_amd64.deb
../hip-amdgpu-pro_20.10-1028677_amd64.deb
../vulkan-amdgpu-pro_20.10-1028677_i386.deb
autoreconf: running: /nix/store/542b8lqvvn2ixy25kcm43i2i3bhl4cdg-autoconf-2.69/bin/autoheader --force
../vulkan-amdgpu_20.10-1028677_i386.deb
../libdrm-amdgpu-amdgpu1_2.4.100-1028677_amd64.deb
../libdrm-amdgpu-dev_2.4.100-1028677_amd64.deb
../libdrm-amdgpu-radeon1_2.4.100-1028677_amd64.deb
../libdrm-amdgpu-utils_2.4.100-1028677_amd64.deb
../libdrm2-amdgpu_2.4.100-1028677_amd64.deb
../libegl1-amdgpu-mesa-dev_19.3.4-1028677_amd64.deb
../libegl1-amdgpu-mesa-drivers_19.3.4-1028677_amd64.deb
../libegl1-amdgpu-mesa_19.3.4-1028677_amd64.deb
../libegl1-amdgpu-pro_20.10-1028677_amd64.deb
../libgbm-amdgpu-dev_19.3.4-1028677_amd64.deb
../libgbm1-amdgpu_19.3.4-1028677_amd64.deb
../libgl1-amdgpu-mesa-dev_19.3.4-1028677_amd64.deb
../libgl1-amdgpu-mesa-dri_19.3.4-1028677_amd64.deb
autoreconf: running: automake --add-missing --copy --force-missing
../libgl1-amdgpu-mesa-glx_19.3.4-1028677_amd64.deb
../libgl1-amdgpu-pro-dri_20.10-1028677_amd64.deb
setting SOURCE_DATE_EPOCH to timestamp 1583881421 of file ./usr/src/amdgpu-5.4.7.33-1028677/pre-build.sh
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
configure.ac:49: installing 'config/compile'
configure.ac:39: installing 'config/config.guess'
configure.ac:39: installing 'config/config.sub'
configure.ac:42: installing 'config/install-sh'
configure.ac:42: installing 'config/missing'
../libgl1-amdgpu-pro-ext-hwe_20.10-1028677_amd64.deb
../libgl1-amdgpu-pro-ext_20.10-1028677_amd64.deb
../libgl1-amdgpu-pro-glx_20.10-1028677_amd64.deb
../libglapi-amdgpu-mesa_19.3.4-1028677_amd64.deb
../libglapi1-amdgpu-pro_20.10-1028677_amd64.deb
../libgles1-amdgpu-mesa-dev_19.3.4-1028677_amd64.deb
../libgles1-amdgpu-mesa_19.3.4-1028677_amd64.deb
../libgles2-amdgpu-mesa-dev_19.3.4-1028677_amd64.deb
../libgles2-amdgpu-mesa_19.3.4-1028677_amd64.deb
../libgles2-amdgpu-pro_20.10-1028677_amd64.deb
../libllvm9.0-amdgpu_9.0-1028677_amd64.deb
cmd/mount_zfs/Makefile.am: installing 'config/depcomp'
../libopencl1-amdgpu-pro_20.10-1028677_amd64.deb
../libosmesa6-amdgpu-dev_19.3.4-1028677_amd64.deb
../libosmesa6-amdgpu_19.3.4-1028677_amd64.deb
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root/usr /build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root/opt/amdgpu-pro /build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
../libxatracker-amdgpu-dev_19.3.4-1028677_amd64.deb
../libxatracker2-amdgpu_19.3.4-1028677_amd64.deb
../llvm-amdgpu-9.0-dev_9.0-1028677_amd64.deb
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/bin/clinfo
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libamdocl-orca32.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libGL.so.1.2
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libEGL.so.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/amdvlk32.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libOpenCL.so.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libamdocl12cl32.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libglapi.so.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/i386-linux-gnu/libGLESv2.so.2
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/xorg/modules/extensions/libglx-ext-hwe.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu-pro/lib/xorg/modules/extensions/libglx.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libGLESv1_CM.so.1.1.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libgbm.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-readobj
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-undname
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-size
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-xray
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-pdbutil
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-symbolizer
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-dwarfdump
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-lto2
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-profdata
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/verify-uselistorder
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-objdump
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-stress
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-jitlink
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cfi-verify
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/lli
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-lipo
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-strings
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-objcopy
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-rtdyld
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-as
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/sancov
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/dsymutil
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cat
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/yaml2obj
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-link
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-nm
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/bugpoint
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-config
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cxxdump
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-split
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-elfabi
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-mca
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-bcanalyzer
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-opt-report
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-diff
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cxxmap
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-mt
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-c-test
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cvtres
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/opt
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-lto
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-exegesis
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-extract
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cxxfilt
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-modextract
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-tblgen
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-dwp
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-ar
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-cov
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-mc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-dis
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/sanstats
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/obj2yaml
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/bin/llvm-rc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/lib/libLLVM-9.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/lib/libRemarks.so.9
../llvm-amdgpu-9.0-runtime_9.0-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/llvm-9.0/lib/libLTO.so.9
../llvm-amdgpu-9.0_9.0-1028677_amd64.deb
../llvm-amdgpu-dev_9.0-1028677_amd64.deb
../llvm-amdgpu-runtime_9.0-1028677_amd64.deb
../llvm-amdgpu_9.0-1028677_amd64.deb
../mesa-amdgpu-common-dev_19.3.4-1028677_amd64.deb
../mesa-amdgpu-omx-drivers_19.3.4-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libxatracker.so.2.5.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libdrm.so.2.4.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libdrm_amdgpu.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libkms.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/amdvlk32.so
../mesa-amdgpu-va-drivers_19.3.4-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/vdpau/libvdpau_radeonsi.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/vdpau/libvdpau_r600.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/vdpau/libvdpau_r300.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libGLESv2.so.2.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/kms_swrast_dri.so
../mesa-amdgpu-vdpau-drivers_19.3.4-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/vmwgfx_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/r600_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/r600_drv_video.so
../opencl-amdgpu-pro-comgr_20.10-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/swrast_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/r200_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/radeonsi_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/radeonsi_drv_video.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/dri/r300_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libEGL.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/gstreamer-1.0/libgstomx.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libOSMesa.so.8.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libdrm_radeon.so.1.0.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libGL.so.1.2.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/i386-linux-gnu/libglapi.so.0.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/lib/libomxil-bellagio0/libomx_mesa.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/vbltest
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/kms-universal-planes
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/modetest
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/kms-steal-crtc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/modeprint
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/amdgpu_test
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/proptest
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/opt/amdgpu/bin/kmstest
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libGL.so.1.2.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libxatracker.so.2.5.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libGLESv2.so.2.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libkms.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libGLESv1_CM.so.1.1.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libEGL.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libgbm.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libOpenCL.so.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libGL.so.1.2
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libdrm_radeon.so.1.0.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/amdvlk32.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libdrm.so.2.4.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libamdocl12cl32.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libglapi.so.0.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libOSMesa.so.8.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libglapi.so.1
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libdrm_amdgpu.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/lib/libLLVM-9.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/lib/libRemarks.so.9
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/lib/libLTO.so.9
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-strings
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/sancov
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-exegesis
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-objcopy
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/opt
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-lipo
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-opt-report
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-bcanalyzer
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-link
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-stress
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-undname
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-lto2
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-readobj
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/yaml2obj
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/dsymutil
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-nm
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cat
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-pdbutil
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/bugpoint
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-xray
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-rtdyld
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-size
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-objdump
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-as
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-modextract
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-config
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-jitlink
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-symbolizer
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-elfabi
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-mt
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-extract
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cxxfilt
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/verify-uselistorder
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-split
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cxxmap
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-c-test
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cvtres
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-mca
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-rc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cxxdump
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-dwp
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cfi-verify
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-cov
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-mc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-ar
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/obj2yaml
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/sanstats
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-profdata
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-dis
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llc
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-dwarfdump
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-tblgen
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/lli
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-lto
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/llvm-9.0/bin/llvm-diff
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/vdpau/libvdpau_radeonsi.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/vdpau/libvdpau_r600.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/vdpau/libvdpau_r300.so.1.0.0
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/gstreamer-1.0/libgstomx.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/radeonsi_drv_video.so
../opencl-amdgpu-pro-dev_20.10-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/swrast_dri.so
../opencl-amdgpu-pro-icd_20.10-1028677_amd64.deb
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/r200_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/vmwgfx_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/amdgpu_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/r300_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/r600_drv_video.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/radeonsi_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/r600_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/dri/kms_swrast_dri.so
shrinking /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib/libamdocl-orca32.so
autoreconf: Leaving directory `.'
configuring
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/0kfdzmmzpi4bh6p5672067ccdv428r3d-zfs-kernel-0.8.3-5.4.28 --with-config=kernel --without-python --with-linux=/nix/store/ly3n7rcqlhms783sy2cyfcwck72jayiv-linux-5.4.28-dev/lib/modules/5.4.28/source --with-linux-obj=/nix/store/ly3n7rcqlhms783sy2cyfcwck72jayiv-linux-5.4.28-dev/lib/modules/5.4.28/build O=\$\(buildRoot\) CC=/nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc HOSTCC=/nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc ARCH=x86_64
checking for gawk... gawk
checking metadata... META file
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make supports nested variables... yes
checking for a BSD-compatible install... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/mkdir -p
checking whether make sets $(MAKE)... yes
checking for gcc... /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc accepts -g... yes
checking for /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc option to accept ISO C89... none needed
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc... none
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep
checking for egrep... /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep -E
checking for fgrep... /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep -F
checking for ld used by /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
../opencl-amdgpu-pro_20.10-1028677_amd64.deb
../opencl-orca-amdgpu-pro-icd_20.10-1028677_amd64.deb
checking command to parse nm output from /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/dd
checking how to truncate binary pipes... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/dd bs=4096 count=1
./configure: line 6965: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -fno-rtti -fno-exceptions... no
checking for /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc option to produce PIC... -fPIC -DPIC
checking if /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc PIC flag -fPIC -DPIC works... yes
checking if /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc static flag -static works... no
checking if /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -c -o file.o... yes
checking if /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -c -o file.o... (cached) yes
checking whether the /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for pkg-config... no
checking dependency style of /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc... none
checking whether to build with code coverage support... no
checking how to create a pax tar archive... gnutar
checking zfs author... OpenZFS on Linux
checking zfs license... CDDL
checking linux distribution... 
checking default package type... rpm
checking default init directory... ${prefix}/etc/init.d
checking default init script type... lsb
checking default init config directory... /etc/default
checking whether initramfs-tools is available... no
checking whether rpm is available... no
checking whether rpmbuild is available... no
checking whether spec files are available... yes (rpm/generic/*.spec.in)
checking whether dpkg is available... no
checking whether dpkg-buildpackage is available... no
checking whether alien is available... no
checking for ld... ld
checking if the linker (ld) is GNU ld... yes
checking for shared library run path origin... done
checking 32-bit host C ABI... no
checking for the common suffixes of directories in the library search path... lib64,lib64
checking for iconv... yes
checking for working iconv... yes
checking for iconv declaration... extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgfmt
checking for gmsgfmt... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgfmt
checking for xgettext... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/xgettext
checking for msgmerge... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgmerge
checking zfs config... kernel
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -Wno-unused-but-set-variable... yes
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -Wno-bool-compare... yes
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -Wframe-larger-than=<size>... yes
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -Wno-format-truncation... yes
checking whether /nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc supports -fno-omit-frame-pointer... yes
checking whether to build with -fsanitize=address support... no
checking whether host toolchain supports SSE... yes
checking whether host toolchain supports SSE2... yes
checking whether host toolchain supports SSE3... yes
checking whether host toolchain supports SSSE3... yes
checking whether host toolchain supports SSE4.1... yes
checking whether host toolchain supports SSE4.2... yes
gzipping man pages under /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/share/man/
strip is /nix/store/nw8qfvhwm8vr0wfd1zb6wfafqqm11wj5-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10/lib 
checking whether host toolchain supports AVX... yes
checking whether host toolchain supports AVX2... yes
checking whether host toolchain supports AVX512F... yes
checking whether host toolchain supports AVX512CD... yes
checking whether host toolchain supports AVX512DQ... yes
checking whether host toolchain supports AVX512BW... yes
checking whether host toolchain supports AVX512IFMA... yes
checking whether host toolchain supports AVX512VBMI... yes
checking whether host toolchain supports AVX512PF... yes
checking whether host toolchain supports AVX512ER... yes
checking whether host toolchain supports AVX512VL... yes
checking whether host toolchain supports AES... yes
checking whether host toolchain supports PCLMULQDQ... yes
checking for target asm dir... asm-x86_64
checking whether to enable pyzfs: ... no
../vulkan-amdgpu-pro_20.10-1028677_amd64.deb
checking kernel source directory... /nix/store/ly3n7rcqlhms783sy2cyfcwck72jayiv-linux-5.4.28-dev/lib/modules/5.4.28/source
checking kernel build directory... /nix/store/ly3n7rcqlhms783sy2cyfcwck72jayiv-linux-5.4.28-dev/lib/modules/5.4.28/build
checking kernel source version... 5.4.28
checking kernel file name for module symbols... Module.symvers
../vulkan-amdgpu_20.10-1028677_amd64.deb
checking whether modules can be built... yes
../xserver-xorg-amdgpu-video-amdgpu_19.1.0-1028677_amd64.deb
../xserver-xorg-hwe-amdgpu-video-amdgpu_19.1.0-1028677_amd64.deb
setting SOURCE_DATE_EPOCH to timestamp 1583881421 of file ./usr/src/amdgpu-5.4.7.33-1028677/pre-build.sh
patching sources
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root/usr/src/amdgpu-5.4.7.33-1028677 /build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
configuring
no configure script, doing nothing
building
/build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root/usr/src/amdgpu-5.4.7.33-1028677 /build/amdgpu-pro-20.10-1028677-ubuntu-18.04/root
patching script interpreter paths in pre-build.sh
pre-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
patching script interpreter paths in /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10
checking for references to /build/ in /nix/store/z69d8p1fdnbxppn3mi1nh2xfs9fjy2lj-amdgpu-pro-20.10...
checking for a BSD-compatible install... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/install -c
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking kernel source directory... Not found
configure: error: 
        *** Please make sure the kernel devel package for your distribution
        *** is installed and then try again.  If that fails, you can specify the
        *** location of the kernel source with the '--with-linux=PATH' option.
mkdir: cannot create directory '/lib': Permission denied
cp: cannot stat '/usr/src/amdgpu-5.4.7.33-1028677/firmware/amdgpu': No such file or directory
note: keeping build directory '/tmp/nix-build-amdgpu-pro-20.10-5.4.28.drv-9'
builder for '/nix/store/13iikcw73fqd848kalgyr4pmpx89qfxc-amdgpu-pro-20.10-5.4.28.drv' failed with exit code 1
note: keeping build directory '/tmp/nix-build-zfs-kernel-0.8.3-5.4.28.drv-9'
note: keeping build directory '/tmp/nix-build-amdgpu-pro-20.10.drv-9'
cannot build derivation '/nix/store/248c0vn75dkfwyaag3l2qma7sgam58mb-nixos-system-ph-ws-20.09.git.1c8a4ad8852M.drv': 1 dependencies couldn't be built
error: build of '/nix/store/248c0vn75dkfwyaag3l2qma7sgam58mb-nixos-system-ph-ws-20.09.git.1c8a4ad8852M.drv' failed
```
