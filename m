From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustCrate: Search for matching Cargo.toml in sub directories
Date: Mon, 09 Mar 2020 15:14:03 +0000
Message-ID: <82155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82155
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When `cargo` builds a git dependency, it will search for a matching `Cargo.toml` in any sub directory. `buildRustCrate` assumes the top-level directory by default which results in the following build failures:

https://github.com/kolloch/crate2nix/issues/33
https://github.com/kolloch/crate2nix/issues/53

In theory, `workspace_member` could be set to the appropriate sub directory upfront but allowing `workspace_member = null` to trigger a search is much mroe convenient. This PR will NOT change the default behavior because the current `buildRustCrate` does not depend on any `Cargo.toml` being present and we'd like to preserve that.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)):
    ```
   nix build -I nixpkgs=. '((import <nixpkgs> {}).callPackage pkgs/build-support/rust/build-rust-crate/test {}).test'

    ```
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82155
base-commit: e2920d957ac60f4cab3f3f21cc7281209b2fe535
