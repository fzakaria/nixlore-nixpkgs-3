From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mdformat-myst: pin to flit-core_3
Date: Sun, 27 Dec 2026 21:37:20 +0000
Message-ID: <608233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608233
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failures for [`python{314,315}Packages.mdformat-myst`](https://github.com/NixOS/nixpkgs/pull/607625#issuecomment-8127606452), due to a [breaking change](https://github.com/pypa/flit/blob/4.2.0/doc/history.rst?plain=1#L81-L83) in `flit` 4 ([downstreamed](https://github.com/NixOS/nixpkgs/pull/591501) then later [merged](https://github.com/NixOS/nixpkgs/pull/601400) in `master` recently).

This is a stopgap until upstream has started on a fix and released it, although because their last release was in November last year, it may be needed for a while (no maintainer activity since January). Revert `flit-core_3` to `flit-core` when upstream has moved away from `[tool.flit.metadata]` and allows `flit` 4, or supersede if not applicable.

`pythonRelaxBuildSystem = [ "flit-core" ];` suggested by the tracking issue won't work here as `mdformat-myst` 0.3.0 still uses `[tool.flit.metadata]`; confirmed to fail with the following error after trying:
```console
pythonRelaxBuildSystemHook: relaxing build requirement: 'flit_core >=2,<4' -> 'flit_core'
...
flit_core.config.ConfigError: The [tool.flit.metadata] table is no longer supported. Switch to the standard [project] table or require flit_core<4 to build this package.
```
Cc @NickCao Follow-up from https://github.com/NixOS/nixpkgs/pull/607625#issuecomment-8127631477

Cc @Sigmanificient Please add `mdformat-myst` to your tracking list: #607761

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of ~~all binary files, usually in `./result/bin/`~~ **the plugin itself through `mdformat.withPlugins`**.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608233
base-commit: defc3881a607d28a952621d2f3981b33d5bd212c
