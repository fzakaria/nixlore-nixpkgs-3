From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_7_4.nvidiaPackages.legacy_580.mod
Date: Fri, 25 Dec 2026 21:54:22 +0000
Message-ID: <607411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607411
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225215422.RyFzEg2_m3fYRUQpYk28tgERpCnHu3VLtU_oItThsIs@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce
```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build --impure --expr 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/a513de42b38496f7a94463836ed96a8bbdda894b.tar.gz"; pkgs = import nixpkgs {}; in pkgs.linuxPackages_7_4.nvidiaPackages.legacy_580.mod'
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
CC [M]  nvidia-drm/nvidia-drm-helper.o
  CC [M]  nvidia-drm/nv-kthread-q.o
  CC [M]  nvidia-drm/nv-pci-table.o
  CC [M]  nvidia-drm/nvidia-drm-gem-nvkms-memory.o
  CC [M]  nvidia-drm/nvidia-drm-gem-user-memory.o
  CC [M]  nvidia-drm/nvidia-drm-gem-dma-buf.o
  CC [M]  nvidia-drm/nvidia-drm-format.o
  CC [M]  nvidia-drm/nvidia-drm-os-interface.o
nvidia-drm/nvidia-drm-drv.c:67:10: fatal error: drm/drm_fb_helper.h: No such file or directory
   67 | #include <drm/drm_fb_helper.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/jlxm0jzck91lvs1aagdcxnxhgl0xgqq1-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: nvidia-drm/nvidia-drm-drv.o] Error 1
make[4]: *** Waiting for unfinished jobs....
nvidia-drm/nvidia-drm-crtc.c: In function 'nv_drm_plane_atomic_reset':
nvidia-drm/nvidia-drm-crtc.c:1930:5: error: implicit declaration of function 'drm_atomic_helper_plane_reset'; did you mean 'drm_atomic_helper_page_flip'? [-Wimplicit-function-declaration]
 1930 |     drm_atomic_helper_plane_reset(plane);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |     drm_atomic_helper_page_flip
nvidia-drm/nvidia-drm-crtc.c: At top level:
nvidia-drm/nvidia-drm-crtc.c:2059:6: error: 'const struct drm_plane_funcs' has no member named 'reset'
 2059 |     .reset                  = nv_drm_plane_atomic_reset,
      |      ^~~~~
nvidia-drm/nvidia-drm-crtc.c:2059:31: error: initialization of 'int (*)(struct drm_plane *, struct drm_property *, uint64_t)' {aka 'int (*)(struct drm_plane *, struct drm_property *, long long unsigned int)'} from incompatible pointer type 'void (*)(struct drm_plane *)' [-Wincompatible-pointer-types]
 2059 |     .reset                  = nv_drm_plane_atomic_reset,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-drm/nvidia-drm-crtc.c:2059:31: note: (near initialization for 'nv_plane_funcs.set_property')
nvidia-drm/nvidia-drm-crtc.c:1921:13: note: 'nv_drm_plane_atomic_reset' declared here
 1921 | static void nv_drm_plane_atomic_reset(struct drm_plane *plane)
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-drm/nvidia-drm-crtc.c: In function 'nv_drm_atomic_crtc_reset':
nvidia-drm/nvidia-drm-crtc.c:2160:5: error: implicit declaration of function 'drm_atomic_helper_crtc_reset'; did you mean 'drm_atomic_helper_check_modeset'? [-Wimplicit-function-declaration]
 2160 |     drm_atomic_helper_crtc_reset(crtc);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |     drm_atomic_helper_check_modeset
nvidia-drm/nvidia-drm-crtc.c: At top level:
nvidia-drm/nvidia-drm-crtc.c:2268:6: error: 'struct drm_crtc_funcs' has no member named 'reset'
 2268 |     .reset                  = nv_drm_atomic_crtc_reset,
      |      ^~~~~
nvidia-drm/nvidia-drm-crtc.c:2268:31: error: initialization of 'int (*)(struct drm_crtc *, struct drm_framebuffer *, struct drm_pending_vblank_event *, uint32_t,  uint32_t,  struct drm_modeset_acquire_ctx *)' {aka 'int (*)(struct drm_crtc *, struct drm_framebuffer *, struct drm_pending_vblank_event *, unsigned int,  unsigned int,  struct drm_modeset_acquire_ctx *)'} from incompatible pointer type 'void (*)(struct drm_crtc *)' [-Wincompatible-pointer-types]
 2268 |     .reset                  = nv_drm_atomic_crtc_reset,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
nvidia-drm/nvidia-drm-crtc.c:2268:31: note: (near initialization for 'nv_crtc_funcs.page_flip_target')
nvidia-drm/nvidia-drm-crtc.c:2152:13: note: 'nv_drm_atomic_crtc_reset' declared here
 2152 | static void nv_drm_atomic_crtc_reset(struct drm_crtc *crtc)
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/jlxm0jzck91lvs1aagdcxnxhgl0xgqq1-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: nvidia-drm/nvidia-drm-crtc.o] Error 1
make[3]: *** [/nix/store/jlxm0jzck91lvs1aagdcxnxhgl0xgqq1-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:2247: .] Error 2
make[2]: *** [/nix/store/jlxm0jzck91lvs1aagdcxnxhgl0xgqq1-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/nvidia-x11-580.196.07-modsrc'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/jlxm0jzck91lvs1aagdcxnxhgl0xgqq1-linux-7.4-dev/lib/modules/7.4.0/source'
make: *** [Makefile:115: modules] Error 2
error: Cannot build '/nix/store/hmsbf3s4xbl88v47jn50cq3b7nycwlgy-nvidia-kernel-modules-580.196.07-7.4.drv'.
```
### Additional context

The LTS legacy 580 branch of the NVIDIA driver required for many older GPUs fails to build against Linux 7.4 due to the following changes in 7.4:

- Commit 6ccc5b5fc1d3 ("drm/fbdev: Move fbdev helpers into client
  library") moved drm/drm_fb_helper.h to drm/clients/drm_fbdev_helper.h.

- The .reset hooks were removed from drm_plane_funcs and drm_crtc_funcs
  in favour of atomic_create_state, which was added in v7.3-rc1 by
  commits 58d426b5ed0d ("drm/crtc: Add new atomic_create_state
  callback") and its plane counterpart.

[CachyOS](https://github.com/CachyOS/kernel-patches/blob/master/7.4/misc/nvidia-580xx/0003-Fix-build-on-Linux-7.4.patch) has a relevant patch that might fix this issue. Whether it is fit for inclusion in Nixpkgs, I am not so sure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

Cannot find a maintainer, but pinging a common contributor: @Kiskae

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607411
