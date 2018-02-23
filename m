From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glm: fix gcc 7.3 support
Date: Fri, 23 Feb 2018 20:05:21 +0000
Message-ID: <35420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35420
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`slop` fails to build after switching to gcc 7.3

The reason seems to be that `glm` did not correctly support gcc 7.3 . Although this issue have been fixed by upstream in https://github.com/g-truc/glm/commit/dd48b56e44d699a022c69155c8672caacafd9e8a , they haven't release any stable version contains the fix.
This PR fixes the issue by fetching new version of `platform.h`. (`patches` and `fetchpatch` cannot be used because that commit have some content which cannot be automatically merged)

cc maintainer @Fuuzetsu

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35420
base-commit: a60774c00b9936bebb977698493214790d1b2bdb
