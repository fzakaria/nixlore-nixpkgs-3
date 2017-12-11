From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] U-Boot: Adds Orange Pi PC build
Date: Mon, 11 Dec 2017 03:30:43 +0000
Message-ID: <32554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32554
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Simply adds [Orange Pi PC](http://www.orangepi.org/orangepipc/) build to u-boot. Nothing fancy, it's all supported upstream by u-boot.

For Linux, the upstreaming of most important parts is already done, the ethernet is coming soon (4.15), so no custom kernel is needed in NixOS. (See #29569 for a 4.13/4.14 kernel with ethernet support.) [Using @dezgeg's ARMv7 installation instructions will work for this board](https://nixos.wiki/wiki/NixOS_on_ARM). u-boot can be installed using the usual sunxi offsets (`bs=1024 seek=8`)

> [Here's the build, if needed](https://stuff.samueldr.com/nixos/uboot-orangepi_pc_defconfig-2017.11.nixpkgs.20171211.1545c3163bc6cf3cd0e81fee73dbf9baf29e5b0b.u-boot-sunxi-with-spl.bin)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Paging @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32554
base-commit: c65107068edae8d7ebdeeee4298c8df6be99fec4
