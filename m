From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Make GHC work on armv7l-linux
Date: Thu, 04 Jan 2018 00:19:43 +0000
Message-ID: <33405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33405
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Get GHC working on `armv7l-linux`

###### Things done

`master` on `armv7l-linux` is currently broken due to #33403, so I can't test this yet on `master`, but it is currently building on the `nixos-unstable-small` channel. I will update this PR when I can make progress on `master`, but these changes are straightforward and only affect ARM builds.

Note that in a few places there are fixes that are also obviously needed for `aarch64-linux` (e.g., LLVM support), but these patches do not address `aarch64-linux` in general as there is more work needed to bootstrap that platform due to GHC 7.10.3 and 8.0.2 dependencies in the toolchain for building 8.2.2.

There will also inevitably be more `haskellPackages` fixes needed for `armv7l-linux` (usually a `dontCheck` here and there, in my experience with my own GHC ARM overlay), but I will tackle those as they come up, as compiling even a small subset of `haskellPackages` on `armv7l-linux` is a multi-day effort.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33405
base-commit: a325405c930a60b5cd241fb6fde8eac2eac8d826
