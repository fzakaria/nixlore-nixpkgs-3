From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.crytic-compile: enable __structuredAttrs, use finalAttrs
Date: Sun, 14 Jun 2026 20:46:34 +0000
Message-ID: <531784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531784
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260614204634.WEBhGPPZYgOdx9xM8EyTa-uMFn-jleZRl6i-GRtMndg@z>

Most of this became obsolete through #554025

- ~~https://github.com/NixOS/nixpkgs/issues/515974~~
- ~~use `finalAttrs`~~
- enable `__structuredAttrs`
- ~~0.3.11 -> 0.4.1, [changelog 0.4.0](https://github.com/crytic/crytic-compile/releases/tag/0.4.0), [changelog 0.4.1](https://github.com/crytic/crytic-compile/releases/tag/0.4.1), 0.4.0 also changed the build system to use `uv_build` `pyproject.toml` with `pyproject.toml` `uv_build` instead of `setuptools` with `setup.py`~~
- enable most tests

Also for `python3Packages.slither-analyzer`:
- ~~relax `crytic-compile` dependency~~
- enable most tests, the ones that are broken already are on master
- enable `__structuredAttrs`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531784
base-commit: 9af8d5918c547227bc0b3b692948064e7bd26faf
