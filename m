From: "martingms" <martingms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mypy-lang: init at 0.4.2
Date: Mon, 11 Jul 2016 17:53:19 +0000
Message-ID: <16864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16864
X-GitHub-Login: martingms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

mypy is a static type checker for Python programs, supporting versions from 2.7 and up.
Description from [http://www.mypy-lang.org](http://www.mypy-lang.org):

>  Mypy is an experimental optional static type checker for Python that aims to combine the benefits of dynamic (or "duck") typing and static typing. Mypy combines the expressive power and convenience of Python with a powerful type system and compile-time type checking. Mypy type checks standard Python programs; run them using any Python VM with basically no runtime overhead.
> 
> Mypy is still in development. Most Python features are supported. 

This package provides `mypy` for static checking, and `stubgen` for generating stubs for modules.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16864
base-commit: 8c81c234d3a3fa9aa38d8ae1c427c66a083c3bce
