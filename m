From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build toolchain for bare-metal arm
Date: Wed, 12 Dec 2018 11:18:01 +0000
Message-ID: <51907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51907
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use Nix shells to setup the build environment for all my development projects. When targeting bare-metal arm platforms, it was possible until a few months ago to use `gcc-arm-embedded`. All would work as expected when passing `--specs=nano.specs` in the `LDFLAGS`.

Now that `gcc-arm-embedded` has been removed, the “way to go” seems to be using `pkgsCross.arm-embedded.buildPackages.gcc`. However, using this one the linker complains:

```
/nix/store/z6pvjan22wqxcg787kyw89jl64dhh2ks-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-ld: cannot find -lc_nano
```

It seems `libc_nano` is part of `newlib-nano`, which is included in arm’s gcc distrubution. In the mean time, `pkgsCross.arm-embedded.buildPackages.gcc` depends on `newlib`, which is not the same.

### Steps to reproduce

1. Setup a project which targets  an arm MCU and uses newlib-nano
2. Setup a Nix shell with `pkgsCross.arm-embedded.buildPackages.gcc
3. Try to build the project
4. It fails, complaining about missing `libc_nano`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.11-100.fc26.x86_64, Fedora, 26 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(***): `"home-manager, nixpkgs-19.03pre159614.f52b7f5c345"`
 - nixpkgs: `/home/***/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51907
