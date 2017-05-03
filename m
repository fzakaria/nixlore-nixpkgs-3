From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] broadcom-bt-firmware: init at 12.0.1.1011
Date: Wed, 03 May 2017 09:54:05 +0000
Message-ID: <25478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25478
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add Broadcomm's WIDCOMM® bluetooth firmware

`broadcom-bt-firmware` can be renamed if need be. I named it that simply because it contains firmware for multiple devices and `broadcom-bt-firmware` is `bt-fw-converter`'s [repository](https://github.com/winterheart/broadcom-bt-firmware)'s name. (It also amusingly contains the firmware and the license that is being violated by redistributing the firmware.)
Adding `broadcom-bt-firmware` to `NixOS`'s `hardware.firmware` should work all with kernels except `4.4`. Making it work for `4.4` would require moving the firmware for each device into a separate package. in order for the firmware to be loaded it must have the non unique name:`BCM.hcd`.

Fixes #21797

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25478
base-commit: f556d94527a4246c044586fa47904643b8c4a89d
