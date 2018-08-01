From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitea: fix undefined variable 'gitea'.
Date: Wed, 01 Aug 2018 06:19:51 +0000
Message-ID: <44293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44293
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 42c35dea37b9ca521c796a2ecc26347bae62051e, which is a cherry-pick of 28c20a4731da9d5ba539e2d1ef6bcf3ddf1026ac uses the variable 'gitea', which is not defined in the 18.03 module.

Fix this by: gitea -> pkgs.gitea

###### Motivation for this change

System updates fail with:

~~~
error: undefined variable 'gitea' at /nix/store/q7bai1bixvpmqv5v5mkr2aw40znx8yhi-nixos-18.03.tar.gz/nixos/modules/services/misc/gitea.nix:269:57
(use '--show-trace' to show detailed location information)
~~~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44293
base-commit: 60fe648295f52fc640451262771146b22d1bfb40
