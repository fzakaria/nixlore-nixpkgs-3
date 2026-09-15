From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] octoprint.plugins: bump 17 outdated plugins to latest stable
Date: Tue, 15 Sep 2026 07:05:07 +0000
Message-ID: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915070507.onj2JXhw4LNUHzCSk3IPlRUXeedy1XIIMnglNNgg6pk@z>

Bumps 17 outdated OctoPrint plugins in `pkgs/by-name/oc/octoprint/plugins.nix` to their latest stable upstream release, one commit per plugin (`octoprint.plugins.<name>: X -> Y`, each with a `Diff:` link), following the batching pattern already established for this file (multiple independent plugin bumps in one PR, e.g. #319931, #356546, #402125).

Also adds `passthru.updateScript = nix-update-script { }` to the shared `buildPlugin` helper, so every plugin in this file can be bumped with `nix-update octoprint.tests.plugins.<name>` instead of hand-editing `version`/`sha256`. This doesn't make these plugins eligible for automated bot updates (`r-ryantm`/`nixpkgs-update` source candidates from Repology, which only sees top-level `pkgs.<name>` attrs — these plugins only exist inside `octoprint`'s own private python package set) — it's a manual/scripted-use convenience only.

**Compatibility**: nixpkgs is still pinned to OctoPrint 1.11.8. Checked every bumped version against its changelog/`setup.py`/`pyproject.toml` for an OctoPrint version requirement — none require OctoPrint >= 2.0. Several upstream authors (obico, octopod, telegram, dashboard, octoklipper, stlviewer, firmwareupdater) are adding OctoPrint 2.0 support in these very releases but keep it additive/dual-compatible with 1.x for now; worth re-checking before bumping further, since that's clearly an active transition period upstream.

**Not bumped**: `ender3v2tempfix` — its last tagged release (`0.0.4`, 2020-09-23) is actually *older* than the commit nixpkgs already pins (`2c4183b`, 2021-04-26, the tip of upstream's `master`, which has two real unreleased bugfixes past that tag). Bumping to the tag would be a regression; nixpkgs is already tracking the correct, most current state.

**`obico`** also switches `format = "setuptools"` to `format = "pyproject"` (with `setuptools` as the declared build-system): upstream dropped `setup.py` for a `pyproject.toml`-only build somewhere between 2.5.0 and 2.7.0, so the plain version bump fails outright without this — it's a hard build break specific to this bump, not a Python-3.13 runtime issue.

**Relationship to #563428**: three of these bumped plugins (`displaylayerprogress`, `firmwareupdater`, `prusaslicerthumbnails`) still fail to *load* under OctoPrint on Python >= 3.13 after this bump — that's a pre-existing issue unrelated to versioning (dead Python 2 compat imports / a stdlib module removed in 3.13), fixed separately in #563428. This PR deliberately carries none of that fix content, so it's independent and mergeable in either order.

Verified:
- `nix build` on all 17 `octoprint.tests.plugins.*` attrs succeeds.
- `nixosTests.octoprint` (the general OctoPrint VM smoke test) passes.
- Built a real `octoprint.python.withPackages` env containing every packaged plugin and ran OctoPrint's actual `PluginManager.reload_plugins()` against it — 28/32 load cleanly; the 4 failures are exactly `curaenginelegacy` (untouched here) and the 3 named above (bump doesn't change their load-time issue), matching expectations precisely.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Results posted below.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563470
base-commit: fa018aba818b6cea21ee672720cce1fcb5156456
