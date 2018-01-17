From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Wed, 17 Jan 2018 15:17:56 +0000
Message-ID: <33980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build cargo-vendor from source #32254

So I can try to build firefox on aarch64.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I had a go at building `cargo-vendor` using carnix and buildRustCrate. There are a few awkward things here I'd like to tidy, flagged with "TODO" in the source.

- `crateOverrides` in the [documentation][rust.md] suggests that you can override any attribute, with an example for `postPatch`, but my `preBuild` hook was ignored. I very crudely added it, but I don't know how it should work.

- The inference for the source file for a `[[bin]]` section in a `Cargo.toml` file doesn't seem to match cargo. I couldn't find it in the documentation, but the [tests][cargo tests] suggest that the expected location for `foo` is `src/bin/foo.rs`, while accepting `src/main.rs`  with a warning. However in `buildRustCrate`, only `src/main.rs` is checked.

- `cargo-vendor` itself needs to emit a binary called `cargo-vendor` to be a `cargo` subcommand, but it defaults to `cargo_vendor`.

- The `src` attribute for the main target is not optional when using `carnix`, defaulting to `./.`. The crate we're building `cargo-vendor`, is in crates.io, and could be fetched with the same logic as the rest of the dependencies. What's preferred here?

[rust.md]: https://github.com/NixOS/nixpkgs/blob/f297ddb5c97b23756c2a0685536edffeb20720c4/doc/languages-frameworks/rust.md

[cargo tests]: https://github.com/rust-lang/cargo/blob/5763451096449580e18eadcc9f62278b665f4276/tests/build.rs#L1431-L1449

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33980
base-commit: aee7a0e928212c3b092632cab7a083da49dca18d
