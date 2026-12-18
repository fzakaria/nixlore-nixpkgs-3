From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caelestia-shell: 2.5.0 -> 2.6.0
Date: Fri, 18 Dec 2026 16:04:32 +0000
Message-ID: <604270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604270
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218160432.gJ0c43UTKg7Et7mHcZBFlVxC911376n9cUXn6SF5URM@z>

Updates `caelestia-shell` from 2.5.0 to 2.6.0.

[Upstream release notes](https://github.com/caelestia-dots/shell/releases/tag/v2.6.0)

This release adds video wallpaper support and Visage face authentication.
The new media code needs Qt Multimedia at build time and runtime, so I added `qt6.qtmultimedia` to the plugin and shell inputs.
I also patch the new `assets/pam.d/visage` file to use `/run/current-system/sw/lib/security/pam_visage.so`, matching the existing `fprint` and `howdy` patches.

`caelestia-cli` is a dependency of the shell.
Its `pythonMetadataCheckPhase` fails when it is used via `toPythonModule`, because upstream's `pyproject.toml` names the distribution `caelestia`, while the repository and Nixpkgs package are named `caelestia-cli`.
I disabled that check with a comment explaining the mismatch.

I built `caelestia-cli`, including the `toPythonModule` path, `caelestia-shell`, and its reverse dependencies `airlock` and `flightdeck` on `x86_64-linux`, and `caelestia-shell --version` runs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/604270
base-commit: 8141a79337e887df77db021c7ffc627d48086ba3
