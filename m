From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_linux-hardkernel:_4.14.47-139_->_4.14.55-146._Addit?= =?utf-8?q?ionally,_use_vendo=E2=80=A6?=
Date: Mon, 16 Jul 2018 19:40:49 +0000
Message-ID: <43637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43637
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…r defconfig.

###### Motivation for this change
Update this vendor kernel to the latest release, and adopt the defconfig provided by them.

In order to make this build, I had to disable the `gator` module via `extraConfig`. The build error was of the form of not being able to find a header file related to the mali graphics driver. I've left in (commented out) my attempt to address the problem, but it doesn't work. I can provide more info if anyone is interested, and if anyone knows how to fix this properly, I'm all ears.

In any case, disabling the building of `gator` seems to work fine, and I've had this kernel running on my HC1 for the last few days without incident.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43637
base-commit: 2527218725ae613bf0cfcb1792afb646e182ac0d
