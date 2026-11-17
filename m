From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jolt: init at 0.8.37
Date: Tue, 17 Nov 2026 02:22:50 +0000
Message-ID: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117022250.5oH5xzrEJa_48TXvr1lhPsPRZAAq9405VvwjNlsx3WE@z>

Initial packaging of [Jolt](https://github.com/jolt-lang/jolt) (`0.8.37`), a Clojure implementation on Chez Scheme, along with a `programs.jolt` NixOS module and NixOS VM test.

Changes included:
- `maintainers: add yogthos` (`maintainers/maintainer-list.nix`)
  - Adds `@yogthos` to `maintainers/maintainer-list.nix` and lists them as a maintainer alongside `@crimeminister` on both the `jolt` package and `programs.jolt` NixOS module.
- `jolt: init at 0.8.37` (`pkgs/by-name/jo/jolt/package.nix`)
  - Builds `jolt` from `v0.8.37` using `chez`, wraps runtime dependencies (`git`, `unzip`, `openssl`, `cacert`), and enables `versionCheckHook`.
- `nixos/jolt: init module (`nixos/modules/programs/jolt.nix`, `nixos/modules/module-list.nix`, `nixos/tests/jolt.nix`, `nixos/tests/all-tests.nix`)
  - Adds `programs.jolt` with `enable`, `package`, `extraPackages`, and `chezPackage` (`JOLT_CHEZ`) options, plus a NixOS test verifying `jolt --version` and `JOLT_CHEZ`.
- `nixos/doc/rl-2611: add programs.jolt` (`nixos/doc/manual/release-notes/rl-2611.section.md`)
  - Documents the new `programs.jolt` module in the 26.11 NixOS release notes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589285
base-commit: 44ba04e6d1e86b2fd59908b6e15ae9dc67504fd0
