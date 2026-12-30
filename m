From: "alice-dops" <alice-dops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stu: 0.7.6 -> 0.8.0, fix build
Date: Wed, 30 Dec 2026 12:16:44 +0000
Message-ID: <609409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609409
X-GitHub-Login: alice-dops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230121644.YdNOdBYq5kj5VuvII9LUogF3AqN03XQoldvVcSDXacc@z>

Update `stu` from 0.7.6 to 0.8.0.

The previous version fails to build  due to a type inference issue in `wl-clipboard-rs` 0.9.0:

```text
error[E0277]: a value of type `!` cannot be built from an iterator over elements of type `()`
error: could not compile `wl-clipboard-rs` (lib)
```

The new version updates `aws-lc-sys` from 0.27.1 to 0.47.0. Add `aws-lc` and `pkg-config` to support linking against the system library.

Restrict tests to binary unit tests (`  cargoTestFlags = [ "--bins" ];`)  since the new  tests require Docker and LocalStack, which are unavailable in the Nix build sandbox.

See the [upstream Cargo.toml changes](https://github.com/lusingander/stu/compare/v0.7.6...v0.8.0#diff-2e9d962a08321605940b5a657135052fbcef87b5e360662bb527c96d9a615542).

## Things done

- Upgrade version to `0.8.0` and hash
- Add `aws-lc` and `pkg-config` dep 
- Make `aws-lc`build input
- Make `pkg-config`native build input
- Add `--bins` as test flags to prevent docker unit test

### Testing

Successfully built and tested on `x86_64-linux`.

- `nix build .#stu -L`
  - 90 unit tests passed, 0 failed.
- `./result/bin/stu --version`
  - Output: `stu 0.8.0`
- `nix build .#stu.tests.version --no-link -L`
  - Passed.

The 39 Docker-dependent E2E tests are excluded from the Nix build.

```text
test result: ok. 90 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
```

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. (NO IA use, only Antidote for grammar correction for this PR description) 
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609409
base-commit: 41006714c45e7b9fcfc2a9316eed7f723e83279f
