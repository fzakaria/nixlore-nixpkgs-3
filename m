From: "mbld" <mbld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] flake8: 2.5.4 -> 3.0.4
Date: Fri, 30 Sep 2016 12:18:42 +0000
Message-ID: <19104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19104
X-GitHub-Login: mbld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I need a recent version of flake8 to run the current version of spacemacs (python layer).
###### Things done

I replaced/aliased the pep8 package because it is renamed to pycodestyle now. Not sure if this is the right way to keep backwards compatibility until all other packages are referencing pycodestyle instead of pep8.
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19104
base-commit: 73dd89205c8b4936b78f2ab402240fa65f709cbb
