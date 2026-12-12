From: "imikado" <imikado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] godot_4_8: init at 4.8-stable
Date: Sat, 12 Dec 2026 12:27:07 +0000
Message-ID: <601314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314
X-GitHub-Login: imikado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212122707.8dK2C2qN-1YCMtG3b_tEC4jgXaTFMHQFzQICCdYOWT0@z>

- add godot 4.8 release (https://godotengine.org/releases/4.8/)
- godot 4.8 target net10.0, common.nix use now SDK .net 10 because SDK .net 8 fail, no existing package are re compiled
- godot and godot_4 stay with 4.7.
- passthru.tests  are ok
- add dbus and udev on buildInputs to fix export-bin-runs (4.8 templates, SDL3 declare libdbus-1.so.3 and libudev.so.1)
- test done: headless editor, gdscript script , export linux and web, project c# compiled and launched (dotnet 10)
- i used claude code (opus 5.5) to create this version, i hope it will help you to release this latest godot release
cc @corngood @shiryel (if it can help you)

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601314
base-commit: 0f842e129ab65b8f6a71d387ea5fbe2f4f3c4ae5
