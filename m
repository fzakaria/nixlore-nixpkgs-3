From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.88.0 -> 2.99.0
Date: Fri, 20 Nov 2026 16:37:31 +0000
Message-ID: <590905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590905
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120163731.3z8_ODSvgOZnbgV5SaND2JjxJuSxEGBN5cuQ-DykIww@z>

Update `zennotes-desktop` from 2.88.0 to 2.99.0. The diff changes the version, npm dependency hash and source hash, and renames the desktop entry from `zennotes-desktop` to `zennotes` (upstream [ZenNotes/zennotes#1158](https://github.com/ZenNotes/zennotes/pull/1158)): Electron registers with the XDG desktop portal as `zennotes`, so the portal could not match `zennotes-desktop.desktop` and never offered the GlobalShortcuts permission. `Exec` stays `zennotes-desktop %U`; the managed-install substitution and build phases are untouched.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.99.0

Verification:

- The source hash is the `fetchFromGitHub` tag tarball's: `nix store prefetch-file --unpack https://github.com/ZenNotes/zennotes/archive/refs/tags/v2.99.0.tar.gz`. The same command reproduces the v2.88.0 tag's hash that is on master.
- The npm dependency hash was computed by `prefetch-npm-deps` in the upstream [Nix update workflow](https://github.com/ZenNotes/zennotes/actions/runs/49390224835).
- The upstream desktop Nix package [rebuilt on main](https://github.com/ZenNotes/zennotes/actions/runs/49392084771) at `c2ffc37f`, including package layout, linked-library validation, and the headless smoke-launch step.
- The exact nixpkgs derivation was not built locally. This PR relies on nixpkgs CI for that final source build.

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
base-commit: c42a64ac402d7ae94fbd4506f9e40bd0f89b076c
