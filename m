From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumblebee: uses packages from wrong kernel?
Date: Mon, 19 Feb 2018 00:27:46 +0000
Message-ID: <35157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35157
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Just noticed when doing a nixos-rebuild that my system profile apparently involves building nvidia drivers for both my kernel (I've set `boot.kernelPackages = pkgs.linuxPackages_latest`) as well as the current stable (`4.9.82`)? The full output is a bit too large (3.5MB) but here's what I mean:

```console
$ nix-store -q --tree /nix/store/8fc5w9i96na82si3q258jhjjs9kkyv9z-nixos-system-dtznix-18.03.git.b4b8f4e.drv |grep nvidia-x11                                                      18:24:17 on 18-02-18
|   |   |       +---/nix/store/9s5sp4pcjwd5cchhmqlywwr8rrgg9d8n-nvidia-x11-390.25-4.15.4.drv
|   |   +---/nix/store/8w3gzn2kdanflvd463r88pwh3r5njji3-nvidia-x11-390.25.drv
|   |   +---/nix/store/c70fa7w9gs3libddnry315813fz802hp-nvidia-x11-390.25-4.9.82.drv
|   |   +---/nix/store/8w3gzn2kdanflvd463r88pwh3r5njji3-nvidia-x11-390.25.drv [...]
|   |   +---/nix/store/jpskxc9i4889c7pyx56c61pmlfvhvp0v-nvidia-x11-390.25.drv
```

The 4.9.82 variant is input to the bumblebee derivation.

It also is building the stable kernel on the way, which also seems rather unnecessary.

Poking a bit, is it possible the bumblebee's arguments for kernel modules need to be overridden for the current kernel (perhaps [here](https://github.com/NixOS/nixpkgs/blob/d8fb60d1d48f6b6a5773204c3ac05c5b7eb1e932/nixos/modules/hardware/video/bumblebee.nix#L11))? I'm not sure if that's proper or if it should be handled in another way...

Note that AFAIK this has not resulted in any breakage but it seems unexpected if nothing else, and potentially problematic or simply unnecessary.

### Steps to reproduce

* NixOS configuration with `boot.kernelPackages = pkgs.linuxPackages_latest` and `hardware.bumblebee.enable = true`
* Build (or `dry-build` or whatever) and observe attempt to build stable kernel and nvidia drivers against it as well as latest kernel.

## Technical details

(I've yet to boot into a configuration where the above is true, writing this while waiting for the stable kernel to build :innocent:), but just in case it's useful:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.3, NixOS, 18.03.git.596a03e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0dtz5967_a2f5c12`
 - channels(will): `"allvm, nixos-1609-16.09.1943.25f4906da6, unstable-18.03pre127921.9b25b9347d9"`
 - channels(root): `"nixos-18.03pre127921.9b25b9347d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35157
