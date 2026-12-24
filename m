From: "elianora" <elianora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.evdi: Build fails due to missing drm_fb_helper.h
Date: Thu, 24 Dec 2026 14:24:27 +0000
Message-ID: <606937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606937
X-GitHub-Login: elianora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When attempting to build with the `evdi` kernel package with `pkgs.linuxPackages_latest`, the build fails due to a missing `drm/drm_fb_helper.h` file from the 7.4 kernel when using NixOS.

### Steps to reproduce

1. Create a system configuration with nixpkgs 26.11 as the nixpkgs input
2. Remove kernel customizations and switch `boot.kernelPackages` to `pkgs.linuxPackages_latest`
3. Add `config.boot.kernelPackages.evdi` to `config.boot.extraModulePackages`
4. Attempt to build the system via `nixos-rebuild`

### Minimal reproducer
```nix

```
### Expected behaviour

The build should look for the relocated file in `drm/clients/drm_fbdev_helper.c` [here](https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/clients/drm_fbdev_helper.c) and build successfully.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/8w8cs87j4qqfrk5plh8s3m2vzwhnnwnl-evdi-1.15.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/qijpjymfgbcyp3d4h321kb756g18iby9-evdi-1.15.1
       Last 25 log lines:
       > evdi_drm_drv.h:39:10: fatal error: drm/drm_fb_helper.h: No such file or directory
       >    39 | #include <drm/drm_fb_helper.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > evdi_drm_drv.h: At top level:
       > evdi_drm_drv.h:39:10: fatal error: drm/drm_fb_helper.h: No such file or directory
       >    39 | #include <drm/drm_fb_helper.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: evdi_modeset.o] Error 1
       > make[5]: *** [/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: evdi_drm_drv.o] Error 1
       > evdi_drm_drv.h: At top level:
       > evdi_drm_drv.h:39:10: fatal error: drm/drm_fb_helper.h: No such file or directory
       >    39 | #include <drm/drm_fb_helper.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: evdi_cursor.o] Error 1
       > make[4]: *** [/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:2247: .] Error 2
       > make[3]: *** [/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/module'
       > make[2]: *** [/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/139k0s4sc6grpi3kkfsdd48ayr90a3m2-linux-7.4-dev/lib/modules/7.4.0/build'
       > make[1]: *** [Makefile:97: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
```
### Additional context

Note that my system kernel is from the cachyOS flake found [here](https://github.com/xddxdd/nix-cachyos-kernel) but I switched the build instructions to use `pkgs.linuxPackages_latest` for the build process, so the system output below reflects a running system with the cachyOS kernel but attempting to build the non-cachyOS kernel.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.4.0-cachyos, NixOS, 26.11 (Zokor), 26.11.20261220.1fbe61b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- channels(root): `"nixos-26.11"`
- nixpkgs: `/nix/store/f6m1z1j3pnf9kn1v4xdj7mp9q60zq99p-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606937
