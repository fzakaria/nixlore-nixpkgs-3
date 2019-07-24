From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Improve ergonomics of clwrapper
Date: Wed, 24 Jul 2019 16:49:03 +0000
Message-ID: <65342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65342
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`lispPackages.clwrapper` is a useful package for creating nix derivations that support a variety of lisp compilers.  Instead of running the compiler directly (and thus depending on a specific one), you use the `common-lisp.sh` script to actually invoke the compiler.  Neat!  Unfortunately, not all functionality is exposed conveniently.  For example, if you want to get your compiler to load a file, you need to jump through some hoops.  Right now, the easiest way to do that is to source `cl-wrapper.sh` and use the variables it sets.

Over in https://github.com/bradleyjensen/ql2nix, I to source `cl-wrapper.sh` during a `buildPhase`.  Unfortunately, `cl-wrapper.sh` always returns a non-zero exit code when `NIX_LISP_SKIP_CODE` is the empty string.  So, I had to hack around it by tossing a `|| true` into my `buildPhase`.  This PR corrects that.

This PR also makes clwrapper work with CCL.  The `common-lisp.sh` script passes in the path to the `ccl` symlink rather than the path to the actual executable binary.  That causes `cl-wrapper.sh` to fail to recognize the implementation.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65342
base-commit: 6b7c72105e3ce0bfbca0b57769f678a1b5c88ad1
