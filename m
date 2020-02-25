From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: do validateCargoDeps after patchPhase
Date: Tue, 25 Feb 2020 23:14:34 +0000
Message-ID: <81065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81065
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is an attempt to fix some issues that got mentioned in #79975 with the new `fetchCargoTarball` fetcher.

The primary issue seems to be that `validateCargoDeps` is checked during `postUnpack` when `cargoPatches` is not applied yet and builds that have to modify `Cargo.lock` will therefore fail the check.

###### Things done

I tested the `cargo`, `rls` and `clippy` builds which use the `cargoVendorDir` flag, `rink` and `git-dit` (update wip) which use `cargoPatches` to create the `Cargo.lock` and other crates like `cargo-web` or `parinfer-rust` which use the upstream `Cargo.lock`.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/81065
base-commit: b93ef3bf00f36c5cdb80023b5c7b6d83d08e233e
