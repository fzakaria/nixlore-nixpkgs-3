From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] pythonPackages.google-cloud-*: init all 37 modules
Date: Fri, 02 Nov 2018 20:47:17 +0000
Message-ID: <49657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49657
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I will be doing a lot of development with google-cloud in the coming year. Wanted to make sure that all the google python modules are available.

###### Things done

Tests are enabled for every package. All pass entirely. Compared to `azure` and `aws` python tools this is the best set of modules I have seen. No circular dependencies, `pytest` and `mock` are the only testing dependencies.

Many modules have been added. Without this python module [initialization tools I made](https://github.com/costrouc/nixpkgs-dev-tools/blob/master/python/python-package-init.py) this would have taken days.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49657
base-commit: 80f5d78852d22262694390809ee8aedc3f84b032
