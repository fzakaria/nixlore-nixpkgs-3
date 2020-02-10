From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] noto-fonts{,-extra,-cjk}: update
Date: Mon, 10 Feb 2020 21:35:04 +0000
Message-ID: <79762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79762
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It's been over a year since the Noto package has been updated, so I refactored and bumped it. This new version adds support for multiple new Unicode scripts previously not covered in NixOS to my knowledge, including [Siddham](https://en.wikipedia.org/wiki/Siddha%E1%B9%83_script) and [Tangut](https://en.wikipedia.org/wiki/Tangut_script). The license also [changed to SIL OFL 1.1](https://github.com/googlefonts/noto-fonts/blob/master/NEWS.md#all-noto-fonts-now-licensed-under-open-font-license-11).

@GrahamcOfBorg build noto-fonts noto-fonts-extra noto-fonts-cjk

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79762
base-commit: 7948e6785b4aa6a1289645575816e423d85f6aea
