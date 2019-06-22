From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] rust: fix building in debug mode
Date: Sat, 22 Jun 2019 19:13:49 +0000
Message-ID: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#56540 broke a few things regarding rust builds and did not have the intended effect:

- bdd3c3fdcb11416d2e2ef459c2e28caa2235f0f3 intended to support debug builds, but passes an invalid `--debug` flag to `cargo build`
- 60761e65ba38280ce19e1d7e3c4ffd883212a96c intended to make sense of cargo target directories, but breaks cargo.
  1. it deletes `$CARGO_TARGET_DIR/debug`, and symlinking/moving `$CARGO_TARGET_DIR/x86_64-unknown-linux-gnu/debug` to it, assuming they're redundant?
  2. this is an incorrect change, as cargo seems to produce and use both directories for different purposes? Each directory has its own lock file, which cargo attempts to use. When both lock files are symlinked to be the same thing, cargo will deadlock itself.
  3. this prevents `cargo test` from working, the only reason it happens to work now is because this step mangles the release directory, while the default `checkPhase` builds tests in debug mode. Changing `buildType` to `debug` or using `cargo test --release` instead will expose the deadlock.
  4. buildRustPackage provides `releaseDir` for this, anything that hard-codes target/release are messy hm...
      - messageformat=json stuff could maybe be used to find binary paths for packaging purposes instead? This is a a rather annoying and [long-standing](https://github.com/rust-lang/cargo/issues/3670) [limitation](https://github.com/rust-lang/cargo/issues/1924) of cargo.

cc @illegalprime @Ericson2314

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
  - will try this soon, it might take a while..?
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63666
base-commit: 8af32fb4cd9551db0112232bc405f47421303e0a
