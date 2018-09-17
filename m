From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Mon, 17 Sep 2018 23:46:00 +0000
Message-ID: <46765.c422206861@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422206861
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some new modules were added, so the list in the nix expression needs updating:

```diff
diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
index c530cdafbe0..0976dac8b1c 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-pro/default.nix
@@ -90,6 +90,9 @@ in stdenv.mkDerivation rec {
   modules = [
     "amd/amdgpu/amdgpu.ko"
     "amd/amdkcl/amdkcl.ko"
+    "amd/amdkfd/amdkfd.ko"
+    "amd/lib/amdchash.ko"
+    "scheduler/amd-sched.ko"
     "ttm/amdttm.ko"
   ];
 ```

That got the module loading for me, so KVM works.  I started looking at user-space stuff.  Xorg crashes on startup:

```
(II) AMDGPU(0): Direct rendering enabled
      1473:     opening file=/run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so [0]; direct_opencount=18
      1473:
      1473:     /run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so: error: symbol lookup error: undefined symbol: eglCreateImage (fatal)
      1473:     opening file=/run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so [0]; direct_opencount=19
      1473:
      1473:     /run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so: error: symbol lookup error: undefined symbol: eglCreateImage (fatal)
      1473:     opening file=/run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so [0]; direct_opencount=20
      1473:
      1473:     /run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so: error: symbol lookup error: undefined symbol: eglCreateImage (fatal)
      1473:     opening file=/run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so [0]; direct_opencount=21
      1473:
      1473:     /run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so: error: symbol lookup error: undefined symbol: eglCreateImage (fatal)
      1473:     opening file=/run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so [0]; direct_opencount=22
      1473:
      1473:     /run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so: error: symbol lookup error: undefined symbol: eglCreateImage (fatal)
(WW) glamor0: Failed to get GLSL version
(EE) AMDGPU(0): Failed to initialize glamor.
(EE) AMDGPU(0): Acceleration initialization failed
(II) AMDGPU(0): 2D and 3D acceleration disabled
(==) AMDGPU(0): DPMS enabled
(==) AMDGPU(0): Silken mouse enabled
(II) AMDGPU(0): RandR 1.2 enabled, ignore the following RandR disabled message.
(--) RandR disabled
      1473:     opening file=/run/lib/x86_64-linux-gnu/dri/amdgpu_dri.so [0]; direct_opencount=23
      1473:
      1473:     opening file= [0]; direct_opencount=2
      1473:
      1473:
      1473:     closing file=; direct_opencount=1
      1473:     opening file= [0]; direct_opencount=2
      1473:
      1473:
      1473:     closing file=; direct_opencount=1
(II) AIGLX: enabled GLX_MESA_copy_sub_buffer
(II) AIGLX: enabled GLX_ARB_create_context
(II) AIGLX: enabled GLX_ARB_create_context_profile
(II) AIGLX: enabled GLX_EXT_create_context_es2_profile
(II) AIGLX: enabled GLX_INTEL_swap_event
(II) AIGLX: enabled GLX_SGI_swap_control and GLX_MESA_swap_control
(II) AIGLX: enabled GLX_EXT_framebuffer_sRGB
(II) AIGLX: enabled GLX_ARB_fbconfig_float
(II) AIGLX: GLX_EXT_texture_from_pixmap backed by buffer objects
(II) AIGLX: Loaded and initialized radeonsi
(II) GLX: Initialized DRI2 GL provider for screen 0
X: /usr/include/xorg/privates.h:122: dixGetPrivateAddr: Assertion `key->initialized' failed.
(EE)
(EE) Backtrace:
(EE) 0: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (OsSigHandler+0x29) [0x59e5f9]
(EE) 1: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libpthread.so.0 (funlockfile+0x50) [0x7f8b387b9f5f]
(EE) 2: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (gsignal+0x100) [0x7f8b3796cbe0]
(EE) 3: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (abort+0x141) [0x7f8b3796ddc1]
(EE) 4: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (__assert_fail_base+0x117) [0x7f8b379656e7]
(EE) 5: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (__assert_fail+0x42) [0x7f8b37965792]
(EE) 6: /nix/store/rqk1yh49l5l4q8zb9xxsybrw49vxlqq1-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x7cdc) [0x7f8b3207607e]
(EE) 7: /nix/store/rqk1yh49l5l4q8zb9xxsybrw49vxlqq1-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x7d3d) [0x7f8b3207612d]
(EE) 8: /nix/store/rqk1yh49l5l4q8zb9xxsybrw49vxlqq1-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x8057) [0x7f8b32076788]
(EE) 9: /nix/store/rqk1yh49l5l4q8zb9xxsybrw49vxlqq1-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x80cd) [0x7f8b3207685a]
(EE) 10: /nix/store/rqk1yh49l5l4q8zb9xxsybrw49vxlqq1-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x8ade) [0x7f8b32077a85]
(EE) 11: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (xf86CrtcCreateScreenResources+0x2e) [0x4ace8e]
(EE) 12: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (dix_main+0x275) [0x43d955]
(EE) 13: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (__libc_start_main+0xee) [0x7f8b37959b8e]
(EE) 14: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (_start+0x2a) [0x4277da]
(EE)
(EE)
Fatal server error:
(EE) Caught signal 6 (Aborted). Server aborting
```
