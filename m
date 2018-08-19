From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Sun, 19 Aug 2018 13:21:19 +0000
Message-ID: <45330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
this is a second attempt at https://github.com/NixOS/nixpkgs/pull/40746
it should work in any nix-shell where the header file is correctly parsed by clang, as long as -x c++ is
explicitly specified for c++ headers.

This is done in two commits: the first one is the one which wraps bindgen. The second one is an attempt at making tests works. Around 190/300 pass, but the test suite requires nightly rustfmt so most if not all failures are just a question of formatting :(
This second commit is therefore unnecessary, but when we update rustc or when rustfmt becomes stable it may prove useful. I was not sure whether to leave it, so if you think I should remove it from the PR just tell me.

About closure size: to have NIX_CXXSTDLIB_COMPILE populated, the only non absurd way I found was to add clang as propagatedBuildInputs. This is wasteful, but I could not get `libstdcxxHook` to work.

###### Things done

- [] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45330
base-commit: c198bd3b72e04234323d9fc3dc74aaceb664ed28
