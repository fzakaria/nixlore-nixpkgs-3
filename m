From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] afl: fix afl-clang-fast++ by making it a copy of afl-clang-fast, not a symlink
Date: Sat, 18 Apr 2020 22:30:52 +0000
Message-ID: <85520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85520
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`wrapProgram` seems to perform some sort of `realpath` check and ends up wrapping the symlink's target directly, skipping `afl-clang-fast++` entirely. Unfortunately, nix's cc wrapper relies on inspecting `argv[0]` as part of its cpp-mode detection, and will switch back to c mode if it can't find a `++`.

Ultimately it would be nice to have the option to disable this `realpath` check of `wrapProgram`, but for now the penalty is just a small addition to the on-disk size of the package.

cc @thoughtpolice

Anyone interested in this package might also consider approving #76645 which I've just updated similarly. `aflplusplus` is better and more maintainable (has tests!).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85520
base-commit: e233a9d4dd1484d2b79e496d45f5e785642638ef
