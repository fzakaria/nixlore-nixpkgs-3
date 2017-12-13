From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] amdgpu-pro: 17.10 -> 17.40
Date: Wed, 13 Dec 2017 06:39:48 +0000
Message-ID: <31644.c351298148@nixpkgs.nixlore.dev>
In-Reply-To: <31644@nixpkgs.nixlore.dev>
References: <31644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31644#issuecomment-351298148
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus This isn't building for me, here are the logs (linux 4.14.x):
I get the same error when I build with 17.09-release. Any idea what's causing the issue?
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/r6n3n9yfpih6qb6g1yljfy5j51aj7p45-amdgpu-pro-17.40-492261.tar.xz.drv
  /nix/store/sf4fcmhpvjdk4wf0fmyqdvmqn5wvi5vn-amdgpu-pro-17.40-4.14.5.drv
  /nix/store/j5gs932mjmlpw61dy1cxb2d1af7xd4zd-system-path.drv
  /nix/store/ys8h427zghxdrvrv5dkrpgdwxn8y7pbk-dbus-1.drv
  /nix/store/6vm8n76zg5sr0ngi5f11rlbkgbain1hw-unit-dbus.service.drv
  /nix/store/hm1sbfvsxlprwcy8z5pch8k78072i67f-unit-polkit.service.drv
  /nix/store/jywf5pl1zjm29r13ayp4qpw4lwbffslx-unit-systemd-fsck-.service.drv
  /nix/store/dibfzd7nps6dh829nf7hlfdnl91h5pk0-system-units.drv
  /nix/store/vzq8wzgh3lrfsa1vv2ladxaqv5b611r9-user-units.drv
  /nix/store/fc61m0ybdldg0hb0dj5r22qpfsdxnlx0-etc.drv
  /nix/store/j0vg4gyh5746z5vnj4fc6g196hd8jah7-nixos-system-nixos-17.09.2356.cb751f9b1c3.drv
building path(s) ‘/nix/store/p25p4va8flaz9s3vcdib6mpkbfywbfvs-amdgpu-pro-17.40-492261.tar.xz’

trying https://www2.ati.com/drivers/linux/ubuntu/amdgpu-pro-17.40-492261.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  344M  100  344M    0     0  6788k      0  0:00:52  0:00:52 --:--:-- 7109k
building path(s) ‘/nix/store/jh5f0390psrsbybvhpl4mai0jjqyhi4y-amdgpu-pro-17.40-4.14.5’
unpacking sources
unpacking source archive /nix/store/p25p4va8flaz9s3vcdib6mpkbfywbfvs-amdgpu-pro-17.40-492261.tar.xz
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
../libgl1-amdgpu-pro-ext_17.40-492261_i386.deb
../libgl1-amdgpu-pro-glx_17.40-492261_i386.deb
../libglamor-amdgpu-pro-dev_1.19.0-492261_i386.deb
../libgles2-amdgpu-pro_17.40-492261_i386.deb
../libllvm5.0-amdgpu-pro_5.0-492261_i386.deb
../libopencl1-amdgpu-pro_17.40-492261_i386.deb
../libvdpau-amdgpu-pro_17.0.1-492261_i386.deb
../llvm-amdgpu-pro-5.0-dev_5.0-492261_i386.deb
../llvm-amdgpu-pro-5.0-runtime_5.0-492261_i386.deb
../llvm-amdgpu-pro-5.0_5.0-492261_i386.deb
../llvm-amdgpu-pro-dev_5.0-492261_i386.deb
../llvm-amdgpu-pro-runtime_5.0-492261_i386.deb
../llvm-amdgpu-pro_5.0-492261_i386.deb
../mesa-amdgpu-pro-omx-drivers_17.0.1-492261_i386.deb
../opencl-amdgpu-pro-icd_17.40-492261_i386.deb
../vulkan-amdgpu-pro_17.40-492261_i386.deb
../xserver-xorg-video-amdgpu-pro_1.3.99-492261_i386.deb
../xserver-xorg-video-glamoregl-amdgpu-pro_1.19.0-492261_i386.deb
../xserver-xorg-video-modesetting-amdgpu-pro_1.19.0-492261_i386.deb
../amdgpu-pro-lib32_17.40-492261_amd64.deb
../amdgpu-pro_17.40-492261_amd64.deb
../clinfo-amdgpu-pro_17.40-492261_amd64.deb
../gst-omx-amdgpu-pro_1.0.0.1-492261_amd64.deb
../hsa-ext-amdgpu-pro-finalize_1.1.6-492261_amd64.deb
../hsa-ext-amdgpu-pro-image_1.1.6-492261_amd64.deb
../hsa-runtime-tools-amdgpu-pro-dev_1.1.6-492261_amd64.deb
../hsa-runtime-tools-amdgpu-pro_1.1.6-492261_amd64.deb
../libdrm-amdgpu-pro-amdgpu1_2.4.82-492261_amd64.deb
../libdrm-amdgpu-pro-dev_2.4.82-492261_amd64.deb
../libdrm-amdgpu-pro-radeon1_2.4.82-492261_amd64.deb
../libdrm-amdgpu-pro-utils_2.4.82-492261_amd64.deb
../libdrm2-amdgpu-pro_2.4.82-492261_amd64.deb
../libegl1-amdgpu-pro_17.40-492261_amd64.deb
../libgbm1-amdgpu-pro-dev_17.40-492261_amd64.deb
../libgbm1-amdgpu-pro_17.40-492261_amd64.deb
../libgl1-amdgpu-pro-dri_17.40-492261_amd64.deb
../libgl1-amdgpu-pro-ext_17.40-492261_amd64.deb
../libgl1-amdgpu-pro-glx_17.40-492261_amd64.deb
../libglamor-amdgpu-pro-dev_1.19.0-492261_amd64.deb
../libgles2-amdgpu-pro_17.40-492261_amd64.deb
../libllvm5.0-amdgpu-pro_5.0-492261_amd64.deb
../libopencl1-amdgpu-pro_17.40-492261_amd64.deb
../libvdpau-amdgpu-pro_17.0.1-492261_amd64.deb
../llvm-amdgpu-pro-5.0-dev_5.0-492261_amd64.deb
../llvm-amdgpu-pro-5.0-runtime_5.0-492261_amd64.deb
../llvm-amdgpu-pro-5.0_5.0-492261_amd64.deb
../llvm-amdgpu-pro-dev_5.0-492261_amd64.deb
../llvm-amdgpu-pro-runtime_5.0-492261_amd64.deb
../llvm-amdgpu-pro_5.0-492261_amd64.deb
../mesa-amdgpu-pro-omx-drivers_17.0.1-492261_amd64.deb
../opencl-amdgpu-pro-icd_17.40-492261_amd64.deb
../rocm-amdgpu-pro-icd_17.40-492261_amd64.deb
../rocm-amdgpu-pro-opencl-dev_17.40-492261_amd64.deb
../rocm-amdgpu-pro-opencl_17.40-492261_amd64.deb
../rocm-amdgpu-pro_17.40-492261_amd64.deb
../rocr-amdgpu-pro-dev_1.1.6-492261_amd64.deb
../rocr-amdgpu-pro_1.1.6-492261_amd64.deb
../roct-amdgpu-pro-dev_1.0.6-492261_amd64.deb
../roct-amdgpu-pro_1.0.6-492261_amd64.deb
../vulkan-amdgpu-pro_17.40-492261_amd64.deb
../xserver-xorg-video-amdgpu-pro_1.3.99-492261_amd64.deb
../xserver-xorg-video-glamoregl-amdgpu-pro_1.19.0-492261_amd64.deb
../xserver-xorg-video-modesetting-amdgpu-pro_1.19.0-492261_amd64.deb
setting SOURCE_DATE_EPOCH to timestamp 1508371835 of file ./usr/share/doc/amdgpu-pro/changelog.Debian.gz
patching sources
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261 /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root
/nix/store/wgi0y6m6fqxy0pxyazvhbm3wg5qp51qx-0001-disable-firmware-copy.patch
patching file pre-build.sh
Hunk #1 succeeded at 38 (offset 3 lines).
/nix/store/p7k1mfkw7y5h03qliv3wf8cfylvb889p-0002-linux-4.9-fixes.patch
patching file amd/display/amdgpu_dm/amdgpu_dm.c
Hunk #1 succeeded at 3283 (offset 1563 lines).
Hunk #2 succeeded at 3370 (offset 1600 lines).
/nix/store/pbxxxq47z75ja0njfv9vsr897ggrgc9m-0003-Change-seq_printf-format-for-64-bit-context.patch
patching file amd/amdgpu/amdgpu_sa.c
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root
configuring
no configure script, doing nothing
building
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261 /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root
patching script interpreter paths in pre-build.sh
pre-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root
build flags: -j1 -l1 SHELL=/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash -C /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/build modules M=/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261
make: Entering directory '/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/build'
  CC [M]  /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.o
In file included from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6:0,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h: In function 'kcl_drm_universal_plane_init':
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:271:29: error: incompatible type for argument 7 of 'drm_universal_plane_init'
      formats, format_count, type, name);
                             ^~~~
In file included from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_crtc.h:45:0,
                 from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drmP.h:69,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:6,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6,
                 from <command-line>:0:
/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_plane.h:548:5: note: expected 'const uint64_t * {aka const long long unsigned int *}' but argument is of type 'enum drm_plane_type'
 int drm_universal_plane_init(struct drm_device *dev,
     ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6:0,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:271:35: error: incompatible type for argument 8 of 'drm_universal_plane_init'
      formats, format_count, type, name);
                                   ^~~~
In file included from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_crtc.h:45:0,
                 from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drmP.h:69,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:6,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6,
                 from <command-line>:0:
/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_plane.h:548:5: note: expected 'enum drm_plane_type' but argument is of type 'const char *'
 int drm_universal_plane_init(struct drm_device *dev,
     ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6:0,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:270:10: error: too few arguments to function 'drm_universal_plane_init'
   return drm_universal_plane_init(dev, plane, possible_crtcs, funcs,
          ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_crtc.h:45:0,
                 from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drmP.h:69,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:6,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6,
                 from <command-line>:0:
/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_plane.h:548:5: note: declared here
 int drm_universal_plane_init(struct drm_device *dev,
     ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6:0,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h: In function 'kcl_drm_calc_vbltimestamp_from_scanoutpos':
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:332:9: error: too many arguments to function 'drm_calc_vbltimestamp_from_scanoutpos'
  return drm_calc_vbltimestamp_from_scanoutpos(dev, pipe, max_error, vblank_time,
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drmP.h:83:0,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:6,
                 from /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../backport/backport.h:6,
                 from <command-line>:0:
/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/include/drm/drm_vblank.h:173:6: note: declared here
 bool drm_calc_vbltimestamp_from_scanoutpos(struct drm_device *dev,
      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c: At top level:
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:809:2: error: unknown field 'set_busid' specified in initializer
  .set_busid = drm_pci_set_busid,
  ^
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:809:15: error: 'drm_pci_set_busid' undeclared here (not in a function)
  .set_busid = drm_pci_set_busid,
               ^~~~~~~~~~~~~~~~~
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:814:26: warning: initialization from incompatible pointer type [-Wincompatible-pointer-types]
  .get_vblank_timestamp = kcl_amdgpu_get_vblank_timestamp_kms,
                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:814:26: note: (near initialization for 'kms_driver.get_vblank_timestamp')
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:815:26: warning: initialization from incompatible pointer type [-Wincompatible-pointer-types]
  .get_scanout_position = kcl_amdgpu_get_crtc_scanoutpos,
                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.c:815:26: note: (near initialization for 'kms_driver.get_scanout_position')
make[4]: *** [/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/scripts/Makefile.build:315: /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.o] Error 1
make[3]: *** [/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/scripts/Makefile.build:573: /tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu] Error 2
make[2]: *** [/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/source/Makefile:1503: _module_/tmp/nix-build-amdgpu-pro-17.40-4.14.5.drv-0/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261] Error 2
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/a16j3zrm3jvqq7r4jnl0lq6qg24n0nmw-linux-4.14.5-dev/lib/modules/4.14.5/build'
builder for ‘/nix/store/sf4fcmhpvjdk4wf0fmyqdvmqn5wvi5vn-amdgpu-pro-17.40-4.14.5.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/j5gs932mjmlpw61dy1cxb2d1af7xd4zd-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/j0vg4gyh5746z5vnj4fc6g196hd8jah7-nixos-system-nixos-17.09.2356.cb751f9b1c3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/j0vg4gyh5746z5vnj4fc6g196hd8jah7-nixos-system-nixos-17.09.2356.cb751f9b1c3.drv’ failed
```
