From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Sun, 13 Dec 2026 15:55:43 +0000
Message-ID: <601907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155543.u1FzbXKn_793TbNaZcBxX4U1ZMHVI0k3lWQO-ZKtydA@z>

`luarocks-packages-updater` formatted `generated-packages.nix` with whichever nixfmt it was built with, for example the channel's in `nix-shell -p luarocks-packages-updater`. CI checks the file with the treefmt pinned in `ci/`, which can carry a different nixfmt and also runs nixf-diagnose, so a regenerated file could fail the format check.

The updater now builds that treefmt from the checkout being updated and formats through it. Package sets kept outside Nixpkgs still use nixfmt.

nixf-diagnose rejects expressions nixfmt accepts, such as ones with undefined variables. Each package is therefore parsed and formatted on its own first; a package that fails keeps its previous expression instead of making the whole file unformattable and stopping the update.

#495416 also changes `updater.py`; whichever lands second will need a rebase.

Checked on x86_64-linux at `e0c114619b0b`, running `luarocks-packages-updater --no-commit update inspect` with a stub `luarocks` that prints a fixed expression:

- Valid expression: `inspect` is updated, and running `ci/`'s treefmt over the result changes nothing.
- Syntax error, or an undefined variable: `inspect` keeps its previous expression and the updater exits 1 with the error.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601907
base-commit: b836da72535c3f0429c0c70802f36199985f8033
