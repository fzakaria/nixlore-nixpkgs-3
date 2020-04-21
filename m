From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aflplusplus: init at 2.64c
Date: Tue, 21 Apr 2020 21:06:38 +0000
Message-ID: <85720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85720
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the aflplusplus package.
The aflplusplus package is a fork of the afl package, which is already
included in the nixpkgs repository. Currently, only source fuzzing mode
is supported, as I'm not too interested in supporting the qemu fuzzing
mode.

AFL or AFLplusplus wraps the compiler (clang or gcc) and adds instrumentation to aid fuzzing. It also includes a set of tools to help with corpus creation and management, and the actual fuzzing application.

**Note: you need to install clang_9 to use the aflplusplus compiler and python3 for some of the included tools**

###### Motivation for this change

I like using AFL for fuzzing, and AFLplusplus has a lot of improvements over AFL.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@thoughtpolice and @risicle are listed as maintainers for AFL, maybe they're interested in this too (either for maintaining or as a user).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85720
base-commit: c1a6e60335b599881a6aeb9cb10094495a0e0fe0
