From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.{pep,flake8}: undo changes from #19104
Date: Sat, 01 Oct 2016 15:03:30 +0000
Message-ID: <19132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19132
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change introduces breakage because `pycodestyle` and `pep8` are not API compatible and packages have not yet been updated.
The packages that are compatible should be converted to use `pycodestyle` on a per-package basis.

Introduced in #19104 
That PR also updates flake8 which breaks stuff.

This fixes  [virtmanager](http://hydra.nixos.org/build/41480713).

CC @mbld @Mic92 @garbas 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This reverts commit 0986a17edada11da1a910e2a015a4c57ad1279f2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19132
base-commit: 11dd15b6c1f62985959eb3213b76cf8b516f6e56
