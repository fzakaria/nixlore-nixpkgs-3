From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: CONFIG_HIDRAW=y
Date: Sat, 02 May 2020 15:39:52 +0000
Message-ID: <86598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86598
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The linux kernel [arm64 default config](https://github.com/torvalds/linux/blob/master/arch/arm64/configs/defconfig) doesn't include HIDRAW. The kernel docs list this option as "If unsure, say Y". It's been enabled in x86_64 since [12 years ago](https://github.com/torvalds/linux/commit/622e3f28e50fe30cc199c735440cd7c75e0033b0). It's also been in [OpenWRT](https://dev.archive.openwrt.org/ticket/11145.html) for 5 years. I'm not sure why it's not on by default for arm64.

Motivation for this change is feature parity between platforms. I was able to do hidraw input on my desktop and on rpi4 (with rpi kernel), but not an rpi3 with linuxPackages built for aarch64.

That said, I'm not very knowledgeable about kernel modules, and the warning on top of `common-config.nix` sounds scary :) so I'd appreciate someone with more experience weighing in if this is as harmless as it looks, or if we should be more careful with the change.

I tested this by enabling HIDRAW via kernelPatches, works as expected.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86598
base-commit: 31eb2eff1b6531587e4297c5f54d963b9b870473
