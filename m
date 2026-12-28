From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zed-delta: init at 0.33.0
Date: Mon, 28 Dec 2026 07:29:41 +0000
Message-ID: <608373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608373
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228072941.Ys3wY2T2h2A7AneHWTy_Owfkz9arie3PqNlGhP58ic4@z>

Adds [Delta](https://delta.dev), Zed Industries' collaborative AI coding app and CLI, using the official Linux binary releases. The package is marked unfree because Delta itself is proprietary. The attribute is named `zed-delta` because `delta` is already provided by `git-delta`.

The package installs version 0.33.0 for `x86_64-linux` and `aarch64-linux`, wraps both the `delta` CLI and the `delta-app` desktop binary with nixpkgs runtime libraries, disables the built-in updater, and installs the bundled icons and desktop entry. Bundled shared libraries are replaced with nixpkgs' `libunwind`, `libxcb`, and `libxkbcommon`, and the desktop entry uses a relative `Exec=delta open %U` (legacy `delta-app` entries are rewritten accordingly). Install checks validate the desktop entry, wrapper environment, and shared-library resolution, including verifying the nixpkgs libraries are loaded. A custom `updateScript` reads the latest release from `releases.delta.dev` and updates both per-system sources with `update-source-version`.

Verified on `x86_64-linux` by building the package, running its install checks and `delta --version`/`--help` and `delta-app --version`, and evaluating/instantiating for `aarch64-linux`. Also tested the update script both when already up to date and in a simulated version bump with both hashes updated. `./ci/nixpkgs-vet.sh master` passes.

AI assistance disclosure: this contribution was prepared with OpenCode using DeepSeek V4.1 Flash 1214 Free.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608373
base-commit: f720ead1c88d7fa9c02da713e7218eee4911f2f8
