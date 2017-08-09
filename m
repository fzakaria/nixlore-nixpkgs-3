From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox segfaults
Date: Wed, 09 Aug 2017 15:55:14 +0000
Message-ID: <28077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28077
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Virtualbox build segfaults
```bash
[root] ~ nixos-rebuild boot --upgrade

[...]

=========== END OF /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/DynamicConfig.kmk =========
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/version-stamp-raw-api-5.1.26-2017-Oracle_Corporation-Oracle_VM_VirtualBox-5_1--nix
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/version-generated.h
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/version-generated.mk
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/product-generated.h
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/package-generated.h
/tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/obj/VirtualBox_stripped.xidl.ts -> /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/obj/VirtualBox_stripped.xidl
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/vboxapiwrap.kmk
/tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/vboxapiwrap.kmk.ts -> /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/vboxapiwrap.kmk
/nix/store/fix3ygy2pk7xy4l2r3kh7vnq8l748gaa-stdenv/setup: line 965:  2551 Segmentation fault      kmk -j $NIX_BUILD_CORES BUILD_TYPE="release"
builder for ‘/nix/store/7ylbh9939vk6pa3f4gamqr7kxb8z1s1b-virtualbox-5.1.26.drv’ failed with exit code 139
cannot build derivation ‘/nix/store/mnlk2hmnnb1w9fnmv3hy56qpxg803vcd-nixos-system-nixus-17.09pre112427.345b35c48a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mnlk2hmnnb1w9fnmv3hy56qpxg803vcd-nixos-system-nixus-17.09pre112427.345b35c48a.drv’ failed
```
I have this in my `configuration.nix` because I don't want 32-bit guests.
```nix
nixpkgs.config.packageOverrides = pkgs:
    { virtualbox = pkgs.virtualbox.override { enable32bitGuests = false; };
  };
```
System info:
```bash
λ uname -r
4.12.5-hardened
λ nixos-version
17.09pre112370.b32a1199f8 (Hummingbird)
λ nix-env --version
nix-env (Nix) 1.11.13
λ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre112427.345b35c48a"
λ grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28077
