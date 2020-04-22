From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Khronos Vulkan Samples not running
Date: Wed, 22 Apr 2020 22:22:32 +0000
Message-ID: <85817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85817
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am able to build the [Khronos Vulkan Samples](https://github.com/KhronosGroup/Vulkan-Samples) but not run them.
I get an error: `[error] [build/linux/app/main.cpp:75] Failed to initialize volk.`

**To Reproduce**
1. Download and follow the [build instruction](https://github.com/KhronosGroup/Vulkan-Samples/blob/master/docs/build.md#linux) form the [Khronos Vulkan Sample repo](https://github.com/KhronosGroup/Vulkan-Samples)
2. Run one of the examples as described in the [build guide](https://github.com/KhronosGroup/Vulkan-Samples/blob/master/docs/build.md#linux)

**Expected behavior**
With a simple sample application like `hello_triangle` a multi colored triangle is supposed to show up in a window accelerated by Vulkan.

**Additional context**
I am extremely new to nix and nixos, I literally installed it yesterday.
So I am extremely sorry if I am posting this issue in the wrong place.
Please do correct me and I will move my question elsewhere.

I used to use Arch Linux before and I was able to get the samples to run on there.

I checked on the [volk github page](https://github.com/zeux/volk) and it says that if it fails to find a vulkan loader it will throw that error.

I am trying to build it in a separate `nix-shell` with a `default.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
        buildInputs = [
                pkgs.gcc
                pkgs.cmake
                pkgs.mesa
                pkgs.vulkan-headers
                pkgs.vulkan-loader
                pkgs.vulkan-tools
                pkgs.vulkan-validation-layers
                pkgs.glfw2
                pkgs.libGLU
                pkgs.python3
                pkgs.xorg.libX11
                pkgs.xorg.libXcursor
                pkgs.xorg.libXrandr
                pkgs.xorg.libXinerama
                pkgs.xorg.libXi
                pkgs.xorg.libXext
        ];
}
```
I also tried installing the `vulkan-*` packages directly into my system packages but nothing changed.

I read a previous issue #57770 and tried setting the environment variable `VK_ICD_FILENAMES` and deleting the files in `~/.cache/` but that also did not fix the problem.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.5, NixOS, 20.09pre222244.22a3bf9fb9e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre222244.22a3bf9fb9e"`
 - channels(bryan): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/bryan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85817
