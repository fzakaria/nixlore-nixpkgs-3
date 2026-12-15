From: "guicybercode" <guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openterface-qt: 0.5.31 -> 0.5.34
Date: Tue, 15 Dec 2026 19:51:00 +0000
Message-ID: <602926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602926
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #601342

On master the build fails at `FirmwareNetworkClient.cpp:231`, because Qt 6.12 made the `candidates.append({..., {}})` call ambiguous. Upstream fixed it in 0.5.34.

Changes:

Bump 0.5.31 -> 0.5.34 and update the hash.

The tag is now `v${finalAttrs.version}`, since upstream started using the `v` prefix.

A `postPatch` adds `video/deviceaccessguard.cpp` to `openterfaceQT.pro`. Upstream forgot to list it, and without it the link fails with an undefined `DeviceAccessGuard`. Upstream main is still missing that entry too.

Upstream changelog:

- [0.5.32](https://github.com/TechxArtisanStudio/Openterface_QT/releases/tag/0.5.32) adds new keyboard layouts, moves serial I/O to a worker thread and makes the TCP server listen only on loopback by default, which is a behavior change.
- [0.5.33](https://github.com/TechxArtisanStudio/Openterface_QT/releases/tag/0.5.33) fixes the black screen with GStreamer on Linux.
- [0.5.34](https://github.com/TechxArtisanStudio/Openterface_QT/releases/tag/v0.5.34) fixes the hang at startup with no device connected and includes the Qt 6.12 fix.

Tested: built on x86_64-linux with sandbox on. `ldd` shows no missing libs, `--list-backends` exits 0 and lists ffmpeg and gstreamer, and a headless run (offscreen) didn't crash. The udev check and nixfmt pass. I don't have the Openterface hardware, so video, serial and HID are untested. I didn't run nixpkgs-review, but nothing depends on this package.

Cc @samw @wlcx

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602926
base-commit: 74c0a847f19c5ee611ef607db2bb680692362861
