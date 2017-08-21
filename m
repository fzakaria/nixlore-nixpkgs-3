From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Mon, 21 Aug 2017 00:36:31 +0000
Message-ID: <28428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to use `awsebcli` at work and it wasn't in `nixpkgs` yet.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Also:

- moved `colorama_3_7` from the awscli derivation into `python-packages` since both `awscli` and `awsebcli` depend on it.
- refactored some of the parent derivations that I needed to override in order to use `fetchPypi`, which AFAICT is preferred for python packages (https://github.com/NixOS/nixpkgs/pull/25202#discussion_r113117919, https://github.com/NixOS/nixpkgs/pull/26078).
- I tried to find what is the current best practice regarding versioning derivation names but it appears that although there is [a section in the manual](https://nixos.org/nixpkgs/manual/#sec-package-naming) about it there is a lot of bikeshedding still (https://github.com/NixOS/nixpkgs/issues/17625), so I just went with what I think is sensible based on the names of other derivations in `pythonPackages` (`package_V_V`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28428
base-commit: a7637b37955f1beacfe6c0b153fb11e086bb4762
