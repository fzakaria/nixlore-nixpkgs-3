From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustup: add helper to bring dev pkgs in for compilition
Date: Tue, 10 Dec 2019 19:42:40 +0000
Message-ID: <75453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75453
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When compiling `-sys` crates, some dependent libraries will be found using `pkg-config` and get linked. Since our `pkg-config` use setup-hook to locate pkgs, that means we need to compile always in `nix-shell -p pkg-config <other-deps>`. Installing these packages globally does not work.

This PR introduces a helper function providing a customized `rustup` wrapper to make some often-used developing packages available for compiling, without the requirement of `nix-shell` every time.

###### Usage:
- `nix-env -iE 'with import <nixpkgs> {}; rustup-with-dev { devPkgs = [ openssl.dev ]; }'`
- `cargo build some_crate_using_openssl_sys # Feel free`

###### More concerns:
- Should we name it to `rustup_configurable` just like `vim_configurable`? (With maybe future extension?)
- More documentation?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75453
base-commit: 5b4908c1d6cd7a0749c6b553154e3bcb9d3b7723
