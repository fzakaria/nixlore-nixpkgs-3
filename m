From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 25 Jan 2020 21:09:32 +0000
Message-ID: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] go through the logs and look for suspicious warnings
      - filed: https://bugs.llvm.org/show_bug.cgi?id=44726 (bootstrap w/ `gcc`)
      - filed: https://bugs.llvm.org/show_bug.cgi?id=44727 (bootstrap w/ `gcc`)
      - filed: https://bugs.llvm.org/show_bug.cgi?id=44808 (harmless warning)
- [x] `llvm` being built twice for `llvmPackages_10` ? Understood, with `polly` and without.

Reaching out to @dtzWill for pointers.

Miscellaneous:
- needs to be changed to target the `staging` branch? Not needed, no mass rebuilds will happen.
- check which patches are still necessary (and why) -- All needed.
- optionally: add `libcompression` as a dependency? (Nope, non-free.)

My build system is a MacBook Pro with High Sierra (macOS 10.13.6).

###### Motivation for this change

Get on the llvm-10 bandwagon, learn how to do `nix` stuff.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78482
base-commit: 82cbc6af3cbb77a07e1725554119e0fb032d7cf6
