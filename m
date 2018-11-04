From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Sun, 04 Nov 2018 02:32:23 +0000
Message-ID: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change & Things done

Jupyter has moved their releases to [only supporting python 3+](https://github.com/jupyter/roadmap/blob/master/accepted/migration-to-python-3-only.md). This has blocked upgrading of several python packages within `nixpkgs`. These include `ipython`, `ipykernel`, and `jupyter`. This PR upgrades to newest releases while keeping python 2.7 support for these packages as well.

I would like input on if this is the appropriate way to support multiple versions. The important details are in the changes to `python-packages.nix`

This expression allows support for the most recent versions of `ipython` for each python version.

This update required making `prompt_toolkit` 2.x.x the default version. I have ensure that all applications that depended on prompt_toolkit 1.x.x still work. This issue was addressed recently with https://github.com/NixOS/nixpkgs/pull/49853.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/49721
base-commit: 67dafdb271017f6013f4ddcd7b52f8ba697dca60
