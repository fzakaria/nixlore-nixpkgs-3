From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-limit: 0.0.13 -> 0.0.14
Date: Fri, 25 Dec 2026 09:05:10 +0000
Message-ID: <607154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607154
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update cargo-limit from 0.0.13 to 0.0.14.

Changelog: https://github.com/cargo-limit/cargo-limit/releases/tag/0.0.14 ([diff](https://github.com/cargo-limit/cargo-limit/compare/0.0.13...0.0.14))

- Added: `--filter` option and `CARGO_FILTER` variable to filter messages by file pattern (#46).
- Fixed: warnings no longer bury build script errors (#78).

No breaking changes.

AI use: I used Claude Code (claude-opus-5-5) to prepare the bump, run the build and tests, and write this description. I reviewed the result.

Tested on x86_64-linux only.

Package check (with `cargo` and `rustc` on `PATH`, in a scratch crate):
- `cargo-lcheck --help` shows the new `--filter <REGEX>` and `CARGO_FILTER` entries.
- `cargo-lcheck` on a crate with one warning and one error shows only the error.
- `cargo-lcheck --filter nomatch` shows no compiler messages.
- `cargo-lrun` builds and runs the crate.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607154
base-commit: c5a6888f4f88c08f6e50a00f0faea7b745c54e3d
