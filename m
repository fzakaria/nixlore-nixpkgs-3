From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-drivers: refactor & nvidia_x11 -> nvidia-drivers
Date: Wed, 23 Sep 2015 07:35:43 +0000
Message-ID: <10015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10015
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Support for version 355+
  - NVIDIA has added experimental support for EGL, bringing wayland support
    closer (does not work with wayland yet)
- Fix i686 support (for whatever thats worth)
  - Cuda UVM is only supported on x86_64 for 346+
- Rename nvidia_x11 -> nvidia-drivers
  - The NVIDIA driver package contains drivers for several things beyond X.Org
    so referring to it as an X11 driver is inaccurate.
  - Updated references to reflect these change
    - While updating these references it appears several packages are not
      linking against nvidia-drivers correcty, in that they use a specific
      version. Better seperation of kernelspace & userspace is required to
      solve conflicts with some packages.
- Use the long-lived driver as the default
  - Currently the short lived driver is used which may contain breaking changes.
- Add short-lived driver
  - Available as "nvidiaUnstable" in services.xserver.videoDrivers
- Remove support for 173.xx & 304.xx
  - These driver branches require versions of the kernel or xorg-server that are
    no longer supported in nixpkgs.
- Fix patchelf --shrink-rpath
- Install everything explicitly to catch build failures due to changes
- Cleanup shared object version symlinking, _.so_
- Cuda fixes
  - Add missing cuda executables and manpages
- GTK+3 support and used by default (GTK+3 is supported for 346+)
  - nvidia-settings now works correctly on high dpi displays
- Add additional seperation of kernelspace and userspace to fix packaging of
  packages building against the nvidia-drivers. This is currently imcomplete,
  but the ground work for doing so is complete.
- Add nvidia default application profiles
- Cleanup buildinputs

cc @edolstra @vcunat 

All branches have been tested, as well as 32-bit lib support on x86_64.

Versions 173.xx & 304.xx are removed because they are ABI incompatible with
xorg-server 1.17, which is the current version in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10015
base-commit: 735f0f2ca8b9da0791554a6335f2f0b1238ffad8
