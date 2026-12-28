From: "stevedat" <stevedat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vielotus: init at 2.1.8
Date: Mon, 28 Dec 2026 08:00:29 +0000
Message-ID: <608383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608383
X-GitHub-Login: stevedat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228080029.WGn9c-tnrSes47l8P4L8mFY-wlkp4M4gAGYHEA3yEI4@z>

Add [VieLotus (SenBoard)](https://senboard.app) (`2.1.8`) — Vietnamese and multilingual input method engine built from source with a shared C++20 core (`libVieLotusCAPI`), IBus engine (`ibus-engine-vielotus`), Fcitx5 addon (`vielotus.so`), and GTK3/PyGObject settings GUI (`vielotus-settings`).

Release: https://github.com/stevedat/VieLotus-IM/releases/tag/v2.1.8

Notes:
- Upstream is dual-licensed `GPL-3.0-only OR LicenseRef-VieLotus-Commercial`; packaged under `lib.licenses.gpl3Only`.
- Commit `maintainers: add stevedat` mirrors the identical entry in open PR #602736 (`nidooffice: init at 0.13.4`).
- Enables `__structuredAttrs = true;` (per `nixpkgs-vet` NPV-166).
- Built and verified on `x86_64-linux` (Ubuntu host running Nix):
  - `nix-instantiate --eval --strict -A vielotus.meta` passed (`problems = { }`, `license = gpl3Only`).
  - `nix-build --no-out-link lib/tests/maintainers.nix` passed (`checked-maintainers-success`).
  - `nix-build -A vielotus --no-out-link` built `/nix/store/n423kn3wx3q8433ycgbglffi4cx8pvs3-vielotus-2.1.8` including `checkPhase`.
  - `env -i .../libexec/ibus-engine-vielotus --self-test` passed (`libVieLotusCAPI=2.1.8, 8-lang + zero-preedit`).
  - `ldd` confirms both `ibus-engine-vielotus` and `lib/fcitx5/vielotus.so` resolve `libVieLotusCAPI.so.0` to the Nix store path with no missing libraries.
  - Note: on a non-NixOS Ubuntu host, calling host `/usr/bin/ldd` from `vielotus-settings --doctor` can emit `GLIBC_PRIVATE` lines against Nix's glibc; interactive GTK GUI and live IBus/Fcitx5 desktop sessions were not run in this sandbox.

AI disclosure: Assisted by an LLM to draft `package.nix`, verify tarball replacements and the NAR hash, and prepare this PR; built, tested, and reviewed on `x86_64-linux` by `@stevedat`.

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
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608383
base-commit: 29278ef6c220dac951bc685f9b47b361cd932680
