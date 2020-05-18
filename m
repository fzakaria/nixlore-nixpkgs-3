From: "notriddle" <notriddle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustCrate: Replace hyphen with underscore in env variables
Date: Mon, 18 May 2020 09:13:32 +0000
Message-ID: <88054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88054
X-GitHub-Login: notriddle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug that prevents encoding_c from building.

###### Motivation for this change

I tried to use crate2nix to build [a Rust package that depends on mozjs](https://github.com/notriddle/mozjs-example). This depends on encoding_c, which passes this output from `build.rs`:

    cargo:include-dir=$PWD/includes

Which gets rewritten to this env file:

    export DEPS_encoding_c_INCLUDE-DIR=$PWD/includes

This is invalid; nix doesn't allow environment variables to contain hyphens. In any case, it also doesn't match up with how mozjs is trying to reference it [here](https://github.com/servo/mozjs/blob/bdccbdc656fbaf6691ca3a3bc880eed4c499c9f3/build.rs#L152). The mozjs build script expects it to be spelled `DEPS_ENCODING_C_INCLUDE_DIR`, with all of it in `SCREAMING_CASE`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88054
base-commit: 7dc2d5eb9fde2bd82652d8359ba6e2a3287c61be
