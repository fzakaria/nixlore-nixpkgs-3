From: "guicybercode" <guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kphotoalbum: fix build with Qt 6.12
Date: Sat, 19 Dec 2026 16:03:50 +0000
Message-ID: <604715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604715
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`CMakeLists.txt` in `kphotoalbum` 6.1.0 (line 34) computes `MINIMUM_QT6_VERSION_HEX` as `major << 24 | minor << 16 | patch` (`0x6060000` for Qt 6.6.0) instead of `major << 16 | minor << 8 | patch` (`0x60600`, as `QT_VERSION_CHECK` expects) and passes it to `-DQT_DISABLE_DEPRECATED_BEFORE`. Because `0x6060000` is greater than `0x060c00` (Qt 6.12.0), Qt 6.12.1 disables `Q_ENUMS`, which breaks compilation of `Viewer/PhononDisplay.cpp` when including `phonon4qt6/phonon/videowidget.h` (`Q_ENUMS(AspectRatio ScaleMode)`).

This adds a `postPatch` using `substituteInPlace CMakeLists.txt --replace-fail` to fix the shifts from `<< 24` / `<< 16` to `<< 16` / `<< 8`. Kept at 6.1.0 so the fix stays minimal and easy to backport to `release-26.11` (upstream 6.2.0 still has the same bit-shift bug).

### Testing

- `nix-build -A kphotoalbum` on `x86_64-linux` with sandbox enabled passes (previously failed on `master`).
- `ldd` on the built binaries reports no missing libraries.
- `kphotoalbum --version`, `kpa-thumbnailtool --version`, and `kphotoalbum --demo --save-and-quit` offscreen all exit 0.
- `perl -c` on `open-raw.pl` and `nixfmt --check` pass.
- Did not run `nixpkgs-review`, as nothing depends on `kphotoalbum`.

Resolves #603161

Cc @peterhoeg

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604715
base-commit: 647eb847815581bdd529426180326fd1ec241bfb
