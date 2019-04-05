From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] [19.03] deepin updates (#58634)
Date: Fri, 05 Apr 2019 00:40:18 +0000
Message-ID: <58988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58988
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Backport: #58634

[These deepin packages are broken on 19.03](https://hydra.nixos.org/eval/1512701?filter=deepin.&compare=1512681&full=#tabs-still-fail)
That's because `deepin.qt5dxcb-plugin` failed to build.

However these were really out of date, and I don't consider that something
I'd want to have in `19.03`

###### Notes

There were some differences that needed correction and a few conflicts.
But I've resolved them.

This change introduces the following packages:
* https://github.com/NixOS/nixpkgs/commit/3033f19f7e40ec1f86b88b052556d210198dc2c7
* https://github.com/NixOS/nixpkgs/commit/956069fcf0e1b717917dbd12de91f74c302930d9
* https://github.com/NixOS/nixpkgs/commit/a2b904f2914174ab0527870b3b6f00f536a6cb3d

This change omits the following commits from the original pr:
* https://github.com/NixOS/nixpkgs/commit/49c492773ac5ddf09b2b97a5fe9bf0e4e3e099ab
* https://github.com/NixOS/nixpkgs/commit/45f6c5dfe8b334fa9cc83f524b42525abf0986b4
* https://github.com/NixOS/nixpkgs/commit/fe145233212affa542816998cfe2fd25b7550c60
* https://github.com/NixOS/nixpkgs/commit/644f8af0cda8cecf4d5c7f486fcf7c668da01e38

That's because they're unneeded additions for 19.03.

###### Things done

I've ran `nix-review` locally.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58988
base-commit: d97776b10504750c5889e42796813965541b0c12
