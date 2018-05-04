From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/powerManagement: add "med_power_with_dipm" scsiLinkPolicy
Date: Fri, 04 May 2018 17:47:19 +0000
Message-ID: <39982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39982
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Linux kernels 4.15-rc1 and newer added a "med_power_with_dipm" option for SATA link policy management. This is intended for devices which are not stable under "min_power" but need certain LPM features enabled to save power.

Some background:

- https://hansdegoede.livejournal.com/18412.html
- https://patchwork.kernel.org/patch/9952739/

This change adds this new option to `config.powerManagement.scsiLinkPolicy`, and asserts the system is configured to boot with 4.15 or later if this option is set.

It might be desirable to set this as default for kernels 4.15 and newer, as in the newer Fedora kernels. Power savings is nearly as good as "min_power" with much better stability, as seen here: https://fedoraproject.org/wiki/Changes/ImprovedLaptopBatteryLife#User_Experience. In the past, "min_power" was the NixOS default but this was reverted due to stability issues for users; see https://github.com/NixOS/nixpkgs/issues/11276.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39982
base-commit: c68dc2212e22899de52d470198c74abd51935dab
