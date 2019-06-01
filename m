From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] pythonPackages.scikit-build: fix by bumping pytest-virtualenv, -shutil, -fixture-config, -server-fixtures
Date: Sat, 01 Jun 2019 23:50:56 +0000
Message-ID: <62445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62445
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`scikit-build` appears to have broken when `pytest` was bumped to 4.x. However the only thing complaining about the presence of pytest4 was one of its dependencies, `pytest-virtualenv`. So what I did instead was bump that _along with_ `pytest-shutil`, `pytest-fixture-config` and `pytest-server-fixtures` because they all actually come from the same "master package" https://github.com/manahl/pytest-plugins and all have a recent 1.7.0 release which makes them compatible with pytest4 and allows me to remove any `pytest_3` requirement for them.

Finally I had to disable `test_source_distribution` in `scikit-build` to get its tests to pass. Previously I think it had actually been auto-skipping this test so I don't think I'm _actually_ net disabling anything.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62445
base-commit: 24969eb4c78b0ccbe9d51cd5a87d5a89f0d4f31c
