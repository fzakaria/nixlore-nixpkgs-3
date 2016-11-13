From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu-pro fails to build
Date: Sun, 13 Nov 2016 17:58:30 +0000
Message-ID: <20390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20390
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are both errors and warnings while compiling
```
make flags: SHELL=/nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash -C /nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/build modules M=/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407   
make: Entering directory '/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/build'
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_drv.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_device.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_kms.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_atombios.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/atombios_crtc.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_connectors.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/atom.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_fence.o
  CC [M]  /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.o
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c: In function 'amdgpu_move_blit':
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c:291:18: error: incompatible type for argument 4 of 'ttm_bo_move_accel_cleanup'
           evict, no_wait_gpu, new_mem);
                  ^
In file included from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/include/kcl/kcl_ttm.h:6:0,
                 from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/backport.h:9,
                 from <command-line>:0:
/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/include/drm/ttm/ttm_bo_driver.h:1032:12: note: expected 'struct ttm_mem_reg *' but argument is of type 'bool {aka _Bool}'
 extern int ttm_bo_move_accel_cleanup(struct ttm_buffer_object *bo,
            ^
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c:290:6: error: too many arguments to function 'ttm_bo_move_accel_cleanup'
  r = ttm_bo_move_accel_cleanup(bo, fence,
      ^
In file included from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/include/kcl/kcl_ttm.h:6:0,
                 from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/backport.h:9,
                 from <command-line>:0:
/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/include/drm/ttm/ttm_bo_driver.h:1032:12: note: declared here
 extern int ttm_bo_move_accel_cleanup(struct ttm_buffer_object *bo,
            ^
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c: In function 'amdgpu_move_vram_ram':
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c:337:6: error: too few arguments to function 'ttm_bo_move_ttm'
  r = ttm_bo_move_ttm(bo, true, no_wait_gpu, new_mem);
      ^
In file included from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/include/kcl/kcl_ttm.h:6:0,
                 from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/backport.h:9,
                 from <command-line>:0:
/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/include/drm/ttm/ttm_bo_driver.h:979:12: note: declared here
 extern int ttm_bo_move_ttm(struct ttm_buffer_object *bo,
            ^
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c: In function 'amdgpu_move_ram_vram':
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c:370:2: error: the address of 'tmp_mem' will always evaluate as 'true' [-Werror=address]
  r = ttm_bo_move_ttm(bo, true, no_wait_gpu, &tmp_mem);
  ^
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c:370:6: error: too few arguments to function 'ttm_bo_move_ttm'
  r = ttm_bo_move_ttm(bo, true, no_wait_gpu, &tmp_mem);
      ^
In file included from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/include/kcl/kcl_ttm.h:6:0,
                 from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/backport.h:9,
                 from <command-line>:0:
/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/include/drm/ttm/ttm_bo_driver.h:979:12: note: declared here
 extern int ttm_bo_move_ttm(struct ttm_buffer_object *bo,
            ^
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c: In function 'amdgpu_bo_move':
/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.c:432:7: error: too few arguments to function 'ttm_bo_move_memcpy'
   r = ttm_bo_move_memcpy(bo, evict, no_wait_gpu, new_mem);
       ^
In file included from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/include/kcl/kcl_ttm.h:6:0,
                 from /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/../backport/backport.h:9,
                 from <command-line>:0:
/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/include/drm/ttm/ttm_bo_driver.h:1002:12: note: declared here
 extern int ttm_bo_move_memcpy(struct ttm_buffer_object *bo,
            ^
cc1: all warnings being treated as errors
make[4]: *** [/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/scripts/Makefile.build:290: /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu/amdgpu_ttm.o] Error 1
make[3]: *** [/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/scripts/Makefile.build:440: /tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407/amd/amdgpu] Error 2
make[2]: *** [/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/source/Makefile:1471: _module_/tmp/nix-build-amdgpu-pro-16.30-4.8.7.drv-0/amdgpu-pro-driver/root/usr/src/amdgpu-pro-16.30.3-315407] Error 2
make[1]: *** [Makefile:150: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/fpix87xkclr4ywd47r84i3jhwdq7ccx3-linux-4.8.7-dev/lib/modules/4.8.7/build'
builder for ‘/nix/store/ynm7qary3vggw9d46rr7h6iadrqd1yl4-amdgpu-pro-16.30-4.8.7.drv’ failed with exit code 2
```
### Steps to reproduce

Set `services.xserver.videoDrivers = [ "amdgpu-pro" ];`

## Technical details

* System: 16.09.1024.c859ea0 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1024.c859ea0"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20390
