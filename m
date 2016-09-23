From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Fri, 23 Sep 2016 02:26:03 +0000
Message-ID: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds the latest [proprietary AMD gpu drivers](http://support.amd.com/en-us/kb-articles/Pages/AMD-Radeon-GPU-PRO-Linux-Beta-Driver%e2%80%93Release-Notes.aspx), which include a vulkan driver.  It's loosely based on the ati proprietary package.  The patches for the kernel module come from the gentoo/arch packages, and allow it to be built for linux 4.4-4.7.  It looks like 4.8 will require more patches.

The driver can be activated by setting:

```
services.xserver.videoDrivers = [ "amdgpu-pro" ];
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Test 64-bit OpenGL
- [x] Test 64-bit Vulkan
- [ ] Test 64-bit OpenCL
- [x] Test 64-bit vdpau
- [x] 32-bit build
- [x] Test 32-bit OpenGL
- [x] Test 32-bit Vulkan
- [ ] Test 32-bit OpenCL
- [x] Test 32-bit vdpau

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18861
base-commit: 5f3ddfb0fe85b23c3ae72957617e101c64660919
