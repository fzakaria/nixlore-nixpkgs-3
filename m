From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Fri, 21 Apr 2017 02:09:50 +0000
Message-ID: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The nouveau driver requires firmware blobs from nvidia in order to enable proper acceleration on some cards (mine's a GK107).

This PR adds support for fetching and extracting the firmware which then needs to be included in the configuration. In order to test this out, you need to do the following:

1. Change to the ```modesetting``` driver in configuration.nix:
```nix
{
  services.xserver.videoDrivers = [ "modesetting" ];
}
```

2. Load the firmware files:
``` nix
{
  boot.extraModprobeConfig = "options nouveau config=NvGrUseFw=1";
  hardware.firmware = with pkgs; [ firmwareLinuxNvidia ];
}
```

3. Add ```vdpauinfo``` to the global environment (you can also just use nix-env -i) which we will need later:
``` nix
{
  environment.systemPackages = with pkgs; [ vdpauinfo ];
}
```

4. Generate the new configuration:
```shell
sudo nixos-rebuild boot -I nixpkgs=https://github.com/peterhoeg/nixpkgs/archive/p/nvidia.tar.gz
```

5. Reboot and run ```vdpauinfo``` to trigger the loading and check in the journal that there are no errors:

```shell
vdpauinfo
journalctl -b | grep -i nouveau
```

6. ```vdpauinfo``` should also tell you that you have acceleration:

```shell
vdpauinfo | head -n 30

display: :0   screen: 0
API version: 1
Information string: G3DVL VDPAU Driver Shared Library version 1.0

Video surface:

name   width height types
-------------------------------------------
420    16384 16384  NV12 YV12
422    16384 16384  UYVY YUYV
444    16384 16384  Y8U8V8A8 V8U8Y8A8

Decoder capabilities:

name                        level macbs width height
----------------------------------------------------
MPEG1                           0 65536  4096  4096
MPEG2_SIMPLE                    3 65536  4096  4096
MPEG2_MAIN                      3 65536  4096  4096
H264_BASELINE                  41 65536  4096  4096
H264_MAIN                      41 65536  4096  4096
H264_HIGH                      41 65536  4096  4096
VC1_SIMPLE                      1 65536  4096  4096
VC1_MAIN                        2 65536  4096  4096
VC1_ADVANCED                    4 65536  4096  4096
MPEG4_PART2_SP                  3 65536  4096  4096
MPEG4_PART2_ASP                 5 65536  4096  4096
DIVX4_QMOBILE                  --- not supported ---
DIVX4_MOBILE                   --- not supported ---
DIVX4_HOME_THEATER             --- not supported ---
```


Should this be part of "enableAllFirmware" ?

```meta.hydraPlatforms``` is blanked out as we cannot redistribute the firmware blobs.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25075
base-commit: 30e7377bd87ee08a5fa981eb1901f1ab7bca9707
