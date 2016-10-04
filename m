From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cookiecutter: 1.3.0 -> 1.4.0
Date: Tue, 04 Oct 2016 18:44:46 +0000
Message-ID: <19232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19232
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cookiecutter 1.4.0 is required for supporting certain cookiecutter templates, such as pymodule. (See pydanny/cookiecutter-django#528 for an example).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] python2.7 (working as before)
  - [x] python3.5 (didn't work before, now fixed)
  - [x] pypy (didn't work before, still doesn't work, see below for details)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This version bump changes the dependencies, adding in two new packages
`poyo` and `jinja2_time`.  This in turn fixes python3 support.

In order to get python3Packages.cookiecutter to build, I had to add pytest as
a dependency to whichcraft; I'm not sure why this wasn't already there.

I tried to build pypyPackages.cookiecutter, but the resulting binary
fails with the message:
```
$ cookiecutter gh:audreyr/cookiecutter-pypackage
Traceback (most recent call last):
  File "/nix/store/v1czxi8amljxkp6nxi8x1hxa7lkb6i7c-pypy5.4.1-cookiecutter-1.4.0/bin/.cookiecutter-wrapped", line 8, in <module>
    from cookiecutter.cli import main
ImportError: No module named cookiecutter
```
I'm not sure how to debug this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19232
base-commit: 2040d3f391d454dbf12e7e2ce93501ae73f19a9d
