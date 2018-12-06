From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow skipping the use of the PYTHONNOUSERSITE variable
Date: Thu, 06 Dec 2018 23:45:04 +0000
Message-ID: <51641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51641
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

By default, Nix-installed Python binaries use the `PYTHONNOUSERSITE` variable (see [here](https://docs.python.org/2/using/cmdline.html#envvar-PYTHONNOUSERSITE)) to prevent Python from looking for packages in the user's site-packages directory.

I wanted to be able to install a Python installation that is slightly impure, so that you can run `pip install --user some_package` and then use the resulting package. This is convenient when you want to set up an environment where the user either can't install new Python packages via Nix, or would prefer to use `pip` directly (for example, if a package version isn't available on Nix).

So, this PR introduces a flag `skipNoUserSite` that can be used to disable the `PYTHONNOUSERSITE` setting when needed. The change happens in two places:

1) `pkgs/development/interpreters/python/mk-python-derivation.nix` and `pkgs/development/interpreters/python/wrap.sh`: the change here allows you to disable `PYTHONNOUSERSITE` for individual Python **packages**, i.e. those built by `buildPythonPackage`.
2) `pkgs/development/interpreters/python/wrapper.nix`: the change here allows you to disable `PYTHONNOUSERSITE` for Python **environments**, i.e. those created by `python.withPackages`. It causes every wrapped binary inside the environment to be user site-packages aware.

This flag is purely opt-in, so hopefully it's okay to add a little impurity for this use case :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51641
base-commit: baf664057c244399e38e9c44e2fbc06436c60a53
