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

Update bifrost from 2.8.0 to 2.9.2: https://github.com/maximhq/bifrost/releases/tag/transports/v2.9.2

Changes:

- `bifrost: 2.8.0 -> 2.9.2` — version bump (src, `vendorHash`, `npmDepsHash`).
- `bifrost: build from the published module graph` — drop the `postPatch` that appended workspace `replace` directives for the sibling `core`/`framework`/`plugins/*` modules: `transports/go.mod` already requires published versions of them, so buildGoModule's vendor fetcher resolves them from the proxy. Also drop the now-unused `pkg-config`/`sqlite` inputs (the `mattn/go-sqlite3` driver compiles its bundled amalgamation), and prefix the `main.Version` ldflag with `v` to match upstream's tag/reporting.
- `bifrost: refresh ui npmDepsHash in updateScript` — the update script now also refreshes the `ui` subpackage's `npmDepsHash` via `--subpackage ui`.
- `bifrost: add passthru.buildPlugin` — Go plugins are only loaded by the host when packages shared with it were built identically, so plugins are compiled inside the host module against the host's vendored dependencies (the plugin's own `go.mod`/`go.sum` are dropped) and installed to `lib/bifrost/<pname>.so`.
- `nixosTests.bifrost: load a plugin from buildPlugin` — the test now builds the upstream `hello-world` example plugin through `bifrost.buildPlugin`, configures it via `settings.plugins`, and asserts its post-hook header is served; the service must also stay up past the pricing sync.
- `bifrost: add Shrub24 to maintainers`.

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
base-commit: de4c2f536a9fa8e7afc2733778ed74ca850fb74e
