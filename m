From: "kidd" <kidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] datasette: add setuptools to propagatedBuildInputs
Date: Wed, 27 May 2020 21:03:23 +0000
Message-ID: <89051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89051
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Installed datasette via `nix-shell -p python37Packages.datasette` and even it installed fine, running gave the ['no module named pkg_resources'](https://nixos.wiki/wiki/Packaging/Python#ModuleNotFoundError:_No_module_named_.27pkg_resources.27).

It's my first contribution to nixpkgs and I'm quite noob and I'm still trying to figure out how to tick some of the checkboxes below.

###### Things done
```
nix repl
:l /path/to/my/nixpkgs
:b python37Packages.datasette
:i python37Packages.datasette
c-d
datasette # <- runs ok
```
- [ ] Tested using sandboxing [](([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox)) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89051
base-commit: 4d7a5acd66ef6ff85bcca49c978506686a388307
