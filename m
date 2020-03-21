From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] crystal: change all crystal programs to use buildCrystalPackage and update pkgs
Date: Sat, 21 Mar 2020 05:26:46 +0000
Message-ID: <83054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83054
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See the last comments for more details.

~~The `icr` change is straight forward and only included here to showcase the change in how we build crystal packages.~~

~~The crystal builder will now use a Makefile if one is included by the project, `shards` if we have the required files in place and otherwise build the specified binaries (the old behaviour).~~

Couple of other things to note:
1. we add a few more things to `nativeBuildInputs` that are required by several crystal programs.
2. upstream recommends not building with `--no-debug` so rip that out
3. support copying in a lockfile if the program doesn't have one (`lucky-cli` I'm looking at you)

~~The way I've done the conditionals where we combine bash conditionals with nix conditionals is *very* ugly and I'm not proud of that at all but it works.~~

Cc @manveru as the person we have to thank for having the crystal build infrastructure in the first place.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83054
base-commit: d5c13032d6a36bbc0e9d9f9faa389b1156e05fa7
