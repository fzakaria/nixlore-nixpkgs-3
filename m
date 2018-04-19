From: "danme" <danme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Thu, 19 Apr 2018 12:42:44 +0000
Message-ID: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149
X-GitHub-Login: danme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since I upgraded from NixOS 17.09 to NixOS 18.03, I can't get the vulkan demos running.
The vulkan-loader.demos `cube` executable exits just after start with a Segmentation Fault.

A look into `vulkaninfo` shows that the Presentable Surfaces (xcb) do not have any Formats (count = 0):
```
===========
VULKAN INFO
===========

Vulkan API Version: 1.0.61

INFO: [loader] Code 0 : Meta-layer VK_LAYER_LUNARG_standard_validation all 0 component layers appear to be valid.
INFO: [loader] Code 0 : Found ICD manifest file /run/opengl-driver/share/vulkan/icd.d/nvidia.json, version "1.0.0"
INFO: [loader] Code 0 : Found ICD manifest file /run/opengl-driver-32/share/vulkan/icd.d/nvidia.json, version "1.0.0"

...

Presentable Surfaces:
=====================
GPU id       : 0 (NVS 510)
Surface type : VK_KHR_xcb_surface
Formats:                count = 0
Present Modes:          count = 3
        FIFO_KHR
        FIFO_RELAXED_KHR
        IMMEDIATE_KHR
```

### Good case NixOS 17.09

In `Linux 4.9.86, NixOS, 17.09pre117521.e984f9e48e1 (Hummingbird)` width nvidia "384.111"
I got the expected result again:
```
===========
VULKAN INFO
===========

Vulkan API Version: 1.0.42

INFO: [loader] Code 0 : Found ICD manifest file /run/opengl-driver/share/vulkan/icd.d/nvidia.json, version "1.0.0"
INFO: [loader] Code 0 : Found ICD manifest file /run/opengl-driver-32/share/vulkan/icd.d/nvidia.json, version "1.0.0"

...

Presentable Surfaces:
=====================
GPU id       : 0 (NVS 510)
Surface type : VK_KHR_xcb_surface
Formats:                count = 2
        B8G8R8A8_UNORM
        B8G8R8A8_SRGB
Present Modes:          count = 3
        FIFO_KHR
        FIFO_RELAXED_KHR
        IMMEDIATE_KHR

GPU id       : 1 (NVS 510)
Surface type : VK_KHR_xcb_surface
Formats:                count = 2
        B8G8R8A8_UNORM
        B8G8R8A8_SRGB
Present Modes:          count = 3
        FIFO_KHR
        FIFO_RELAXED_KHR
        IMMEDIATE_KHR

```

### Testing NixOS 17.09 with nvidia 390.48

Same behavior as for NixOS 18.03: Formats count = 0.

### Workaround VK_KHR_xlib_surface

In NixOS 18.03 with nvidia 390.48.

Further investigations show that this is a problem of the VK_KHR_xcb_surface but VK_KHR_xlib_surface is not affected.
Because when I patch the pkgs/development/libraries/vulkan-loader/default.nix to use Xlib:
```
  cmakeFlags = [
    "-DBUILD_WSI_MIR_SUPPORT=OFF"
    "-DBUILD_WSI_XCB_SUPPORT=OFF"
    "-DDEMOS_WSI_SELECTION=XLIB"
    "-DFALLBACK_DATA_DIRS=${libGL.driverLink}/share:/usr/local/share:/usr/share"
  ];
```
I get valid results from vulkaninfo:
```
===========
VULKAN INFO
===========

Vulkan API Version: 1.0.61

INFO: [loader] Code 0 : Meta-layer VK_LAYER_LUNARG_standard_validation all 0 component layers appear to be valid.
INFO: [loader] Code 0 : Found ICD manifest file /run/opengl-driver/share/vulkan/icd.d/nvidia.json, version "1.0.0"
INFO: [loader] Code 0 : Found ICD manifest file /run/opengl-driver-32/share/vulkan/icd.d/nvidia.json, version "1.0.0"

...

Presentable Surfaces:
=====================
GPU id       : 0 (NVS 510)
Surface type : VK_KHR_xlib_surface
Formats:                count = 2
        B8G8R8A8_UNORM
        B8G8R8A8_SRGB
Present Modes:          count = 3
        FIFO_KHR
        FIFO_RELAXED_KHR
        IMMEDIATE_KHR

```


### Testing vulkan-loader 1.1.70 (borrowed from nixos-unstable)

On NixOS 18.03 with nvidia 390.48: Formats count = 0.

But in NixOS 17.09 with nvidia 384.111 it works: Format count = 2.

### Conclusion

I assume that this is a problem of the nvidia driver 390.48 in combination with a XCB surface, Upstream bug?

### Steps to reproduce

Test cube demo (crashes with a Segmentation fault):
1. `nix-shell -p vulkan-loader.demos`
2. `cube`

Inspecting vulkaninfo:
1. `nix-shell -p vulkan-loader`
2. `vulkaninfo | less`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03pre132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.0pre6137_e3cdcf89`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/vas/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39149
