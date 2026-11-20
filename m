From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.88.0 -> 2.100.0
Date: Fri, 20 Nov 2026 16:37:31 +0000
Message-ID: <590905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590905
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120163731.YKChZ4dYbFnHzDi6sDbR-6EcIPDHfdZ-bwoCA_3_lSU@z>

Update `zennotes-desktop` from 2.88.0 to 2.100.0. This updates the version, npm dependency hash and source hash. It also keeps the desktop entry rename from [ZenNotes/zennotes#1158](https://github.com/ZenNotes/zennotes/pull/1158). Electron registers with the XDG desktop portal as `zennotes`, so the desktop entry now uses that name and the portal can offer GlobalShortcuts permission. The command remains `zennotes-desktop %U`.

[Release notes](https://github.com/ZenNotes/zennotes/releases/tag/v2.100.0)

## Verification

- I reproduced the 2.88.0 source hash on master using `nix store prefetch-file --unpack` against the GitHub tag archive. The same command returned `sha256-OlcMLksY4ehWRcBjUNqbjIXrQOdxJ5Hh2IUOGbHkI/c=` for 2.100.0.
- Copied `npmDepsHash` from [release-data.json](https://github.com/ZenNotes/zennotes/blob/85e5c7e2/packaging/nix/release-data.json) after the [hash update build](https://github.com/ZenNotes/zennotes/actions/runs/49623723414) passed.
- The [upstream package build](https://github.com/ZenNotes/zennotes/actions/runs/49639686549) passed on x86_64 Linux.
- The exact nixpkgs derivation still needs nixpkgs CI verification.

- Built on platform (exact nixpkgs derivation):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other contributing docs.
- [x] Upstream desktop package build-verified on x86_64-linux.

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590905
base-commit: 254ee68c13b71df0e3b729f727430d87a3b57574
