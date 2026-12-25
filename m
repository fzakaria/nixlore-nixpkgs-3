From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] bifrost: 2.8.0 -> 2.9.2, add passthru.buildPlugin
Date: Fri, 25 Dec 2026 16:22:08 +0000
Message-ID: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225162208.ZpKOvT5-vFn8Oz7YuOzVhM4oVRtcc6eSmutFYYvruDA@z>

Update `bifrost` from 2.8.0 to 2.9.2. Fixed update script failure and cleaned up derivation. Added passthru.buildPlugin for compiled in go plugins.

- Changelog: https://github.com/maximhq/bifrost/releases/tag/transports/v2.9.2
- Diff: https://github.com/maximhq/bifrost/compare/transports/v2.8.0...transports/v2.9.2

## Changes

- **Version bump:** 2.8.0 → 2.9.2 (`src`, `vendorHash`, and `npmDepsHash` updated).
- **Published module graph:** removed the `postPatch` that appended workspace `replace` directives for the sibling modules; `transports/go.mod` already requires published versions, which the vendor fetcher resolves. Removed the unused `pkg-config` and `sqlite` inputs (the `mattn/go-sqlite3` driver compiles its bundled amalgamation). The `main.Version` ldflag now carries the `v` prefix used upstream.
- **Update script:** refreshes the `ui` subpackage `npmDepsHash` (`--subpackage ui`), so version bumps no longer require a manual fixup.
- **`passthru.buildPlugin`:** builds a plugin inside the host module against the host's vendored dependencies (its own `go.mod`/`go.sum` are dropped), as Go only loads plugins whose shared packages were built identically to the host. Installs to `lib/bifrost/<pname>.so`.
- **Test:** `nixosTests.bifrost` builds upstream's hello-world example plugin via `buildPlugin`, loads it through `settings.plugins`, and asserts that its hook runs.
- **Maintainers:** added `Shrub24`.

Assisted-by: Pi-Bolt (Claude Opus 5.5)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607281
base-commit: e4310ee9a3148ab9ee2f0aa2442cf1c558ac5e09
