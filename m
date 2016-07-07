From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Python: use fixed point combinator
Date: Thu, 07 Jul 2016 19:53:24 +0000
Message-ID: <16784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Curious to see how we could use a fixed-point combinator like is done with Haskell. This should make it a lot easier when we have https://github.com/NixOS/nixpkgs/pull/16005 in. But, this is going to break a lot of code.
- [x] Interpreters are moved, and share layout
- [x] Fixed-point combinator is used. 

Notes:
- interpreter: `pythonNew.cpython35.interpreter` or `pythonNew.cpython35.pkgs.python`
- Overriding interpreter: first `pythonNew.cpython35.interpreter`, and then `pythonNew.cpython35`
- `toolz` package: `pythonNew.cpython35.pkgs.toolz`
- Building environment with `pythonNew.cpython35.buildEnv` or `pythonNew.cpython35.withpackages`
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is mostly just an experiment. I think if we're going this direction we might have to find a way to keep the current route working.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16784
base-commit: 56791034f6e9ae696d258e0f28460a65858bcfad
