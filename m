From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sat, 20 Jan 2018 02:30:19 +0000
Message-ID: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Here’s a first draft of a `pypy3` package, mostly copied from the existing `pypy27`. Before merging, I want to address the following known issues/questions:

- Should I set the maintainer to myself, to @domenkozar who maintains the `pypy27` package I mostly copied, or both?
- Should we make an effort to share common packaging code between `pypy27` and `pypy3`?
- How should we resolve the inconsistency between `pypy27`’s `libPrefix = "pypy5.10"` vs. `pypy3`’s `libPrefix = "pypy3-5.10"`? Should we change the former to `"pypy-5.10"` or `"pypy27-5.10"` or `"pypy2.7-5.10"`?
- Which of the `isPy*` flags should be set by `pypy3`? Should we set none of the existing ones and make a new `isPypy3` flag? Or should we redefine `isPypy` for use by both `pypy27` and `pypy3`, and have `pypy27` set {`isPy2`, `isPy27`, `isPypy`} while `pypy3` sets {`isPy3`, `isPy35`, `isPypy`}?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34066
base-commit: d3e79e6eaa84e85677a0c0a5d5e253267ce4c01f
