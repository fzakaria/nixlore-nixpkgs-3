From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia proprietary legacy driver 304 fails to compile
Date: Wed, 03 Jan 2018 20:23:26 +0000
Message-ID: <33395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33395
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild switch` fails when setting `services.xserver.videoDrivers = [ "nvidiaLegacy304" ]`:
```
   CC           common-utils/nvgetopt.c
   CC           common-utils/common-utils.c
/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash: hostname: command not found
   CC           _out/Linux_x86_64/g_stamp.c
   LINK         _out/Linux_x86_64/nvidia-settings
/nix/store/zi17ydzr9x1kqjcpfjr93iwg1frpmv8s-binutils-2.28.1/bin/ld: i386 architecture of input file `libXNVCtrl/libXNVCtrl.a(NVCtrl.o)' is incompatible with i386:x86-64 output
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:161: _out/Linux_x86_64/nvidia-settings] Error 1
make[1]: Leaving directory '/tmp/nix-build-nvidia-settings-304.137.drv-0/nvidia-settings-304.137/src'
make: *** [Makefile:23: all] Error 2
builder for ‘/nix/store/g5l68b50xj592r15psdl0fmnbqdgw4py-nvidia-settings-304.137.drv’ failed with exit code 2
```

### Steps to reproduce

Set `services.xserver.videoDrivers` as described and do a rebuild.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 17.09.2594.af6aacddc18 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2594.af6aacddc18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```
# lspci | grep VGA
01:00.0 VGA compatible controller: NVIDIA Corporation G72M [GeForce Go 7400] (rev a1)
```

Note: I tried both not having `boot.kernelPackages` set and setting it to `pkgs.linuxPackages_latest`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33395
