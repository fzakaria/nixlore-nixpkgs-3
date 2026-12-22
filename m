From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 19:48:04 +0000
Message-ID: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222194804.WYptUhsuTGbUbK-BCQaiAR3DZVhOE_3gH328CH7s2og@z>

Grimmory looks up `kepubify` (KEPUB conversion for Kobo sync) and `ffprobe` (audiobook chapter metadata) on `PATH`. The package already had both in `buildInputs`, but the `makeWrapper` only set `LD_LIBRARY_PATH`, and the NixOS module sets no `path` on the systemd unit, so neither binary was reachable and Kobo downloads failed with "could not find kepubify binary".

This adds `--prefix PATH : "${lib.makeBinPath [ kepubify ffmpeg-headless ]}"` to the wrapper (`ffmpeg-headless` resolves to its `bin` output, which provides `ffprobe`), fixing it in the package itself so it works both under the NixOS module and standalone. Also adds a regression subtest to `nixosTests.grimmory` asserting both binaries are in the service processes' environment.

Resolves #606042

Verified: `nix build .#grimmory` succeeds; the wrapper resolves `kepubify` and `ffprobe` under an otherwise empty `PATH`; `nix build .#nixosTests.grimmory` passes all subtests including the new PATH check.

AI disclosure: this change was prepared with AI assistance (OpenCode / Muse Ember 1.1) and reviewed locally before submission.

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
  - [x] [NixOS tests] in [nixos/tests].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606093
base-commit: ba9daf047e006c58324f7e86cbc3468a70f44680
