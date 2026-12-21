From: "yurijmikhalevich" <yurijmikhalevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rclip: 4.1.3 -> 5.1.3
Date: Mon, 21 Dec 2026 19:33:52 +0000
Message-ID: <605665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605665
X-GitHub-Login: yurijmikhalevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193352.ZArqQgQLl4ken0v3C8YSAkqMUcM9Bh_uuJB9816Awd0@z>

Hi team! rclip 5 was rewritten in Rust and we need to update how it is being built. [v5 changelog](https://github.com/yurijmikhalevich/rclip/releases/tag/v5.0.0). [Complete changelog](https://github.com/yurijmikhalevich/rclip/releases). The package moves from buildPythonApplication to buildRustPackage, built with system-libs against nixpkgs's onnxruntime, libraw and sqlite. Upgrading rebuilds older rclip indexes after asking first.

The package fetches submodules with the test fixtures to be able to run the 250 unit tests. Let me know if you prefer to do some minimal testing instead.

I used Claude Code to write the package update.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605665
base-commit: 969a8cb9986b8cc212cda83f57ca34d77ae59775
