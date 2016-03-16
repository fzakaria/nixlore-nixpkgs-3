From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nvidia-x11: rewrite build
Date: Wed, 16 Mar 2016 02:51:14 +0000
Message-ID: <13950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13950
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-x11: rewrite build
- Support for version 361+
  - NVIDIA has added experimental support for EGL, bringing wayland
    support closer
  - Support for NVIDIA's new GLVND libraries
- Fix i686 support (for whatever thats worth)
  - Cuda UVM is only supported on x86_64 for 346+
- Fix kernel modules for some platforms & versions
- Use the long-lived driver as the default
  - Previously it was unclear what the practice is for the default.
- Add long-lived, short-lived, beta, vulkan drivers
  - Available as "nvidia/nvidiaLongLived", "nvidiaShortLived",
    "nvidiaBeta", & "nvidiaVulkan" in services.xserver.videoDrivers
- Remove support for 173.xx
  - This driver branch requires a version of xorg-server that is no longer
    supported in nixpkgs.
- Fix patchelf allowing --shrink-rpath to be used
- Install everything explicitly to catch build failures due to changes
- Cleanup shared object version symlinking, _.so_
- Cuda fixes
  - Add missing cuda executables, libraries and manpages
- GTK+3 support and used by default (GTK+3 is supported for 346+)
  - nvidia-settings now works correctly on high dpi displays
- Add additional separation of kernelspace and userspace to fix packaging of
  packages building against the nvidia-drivers. This is currently incomplete,
  but the ground work for doing so is complete.
- Add a consistent source unpack method
- Add nvidia default application profiles
- Add better documentation to builder
- Add X.Org driver config
- Add NVIDIA ICD config
- Cleanup buildinputs (add missing deps & remove unused)

cc @vcunat
After taking a quick look at the current build I didn't want to decipher what is broken and what isn't. This is basically copied verbatim from my build in https://github.com/triton/triton/tree/master/pkgs/all-pkgs/nvidia-drivers, so it contain fixes for all branches and platforms.  I don't currently have a system to test this on, but I believe I fixed all attribute names so that it should just work within nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13950
base-commit: 9f944fb642a2d19f4d388e04376878fccdbe6cc7
