From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] selinuxPackages: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:42 +0000
Message-ID: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022242.jPtYP0tqs28xi5PWNCmvasEvliQQgbee4YM48mBo_3w@z>

Tested on master with `nix-build -A selinuxPackages`, cherry picked all of these commits against staging. Paths for master:
```
/nix/store/l0n25wa71llmkx5f97g0c7z5i07csy52-checkpolicy-3.12.1
/nix/store/a6545x8j6ag5fqa1xn755x1bj59rwdjm-libselinux-3.12.1-bin
/nix/store/iv1ifhsdcracfc7kpp4f5bb1pyz7zb1g-libsemanage-3.12.1
/nix/store/n0zvwshxbxirrndz216nfp1csdjisf86-libsepol-3.12.1-bin
/nix/store/3ibimm94mnkx7nx4bnq9pi5yg2kbwlvg-policycoreutils-3.12.1
/nix/store/2px9z8ir3g0wg0rcpk2ll02ds6gdzb3s-restorecond-3.12.1
/nix/store/w0mxljlsqb9kr9lcp5rzk2q9rm06c6yb-secilc-3.12.1
/nix/store/2p7c0c4y626vgmysjmps6v5mla6f86jk-selinux-python-3.12.1
/nix/store/ksdz71340xp0a5zr4ri75k0mn8xvg7hv-selinux-refpolicy-2.20260922
/nix/store/ma25cglfaphpqfs3g0fkk4z5m9l9sgal-selinux-sandbox-3.12.1
/nix/store/gkbl4cfalvs118s0qihpm67v9a9pkz4s-semodule-utils-3.12.1
/nix/store/nkdxzq2igrx23rz6wvvpyr144l2fwq0c-setools-4.7.1
```
secilc was missing from selinuxPackages, so fixed that.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606748
base-commit: 09bfa4ace5d5292aa6018f6ececc2a9b1a6c4272
