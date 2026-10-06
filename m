From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lnxlink: init at 2026.10.0
Date: Tue, 06 Oct 2026 03:41:23 +0000
Message-ID: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006034123.CI6rDUYJrIoPW9G4rVfjk2W9vK7OIrh9XoWhzHE3dog@z>

Adds [lnxlink](https://github.com/bkbilly/lnxlink), which exposes a Linux machine to Home Assistant over MQTT: sensors for CPU, memory, disk, network, battery and media, and controls like suspend, screenshots and notifications. Each capability is a module, and the optional ones import their python dependencies lazily. So the package needs those in its environment, and `passthru.optional-dependencies` groups them by the lnxlink module that uses them.

I'm using it on NixOS to report this PC to Home Assistant, and I plan to follow with a home-manager module. The upstream author is @bkbilly, who agreed to be listed as a maintainer here. This is the nixpkgs side of https://github.com/bkbilly/lnxlink/issues/257.

This PR is a draft until its dependencies are merged. It was split into smaller PRs, as asked in review, and now holds only `lnxlink: init at 2026.10.0`:

- #606550, `nvitop: move to python3Packages` (merged);
- #606554, `python3Packages.nvsmi`;
- #606555, `python3Packages.pyamdgpuinfo`;
- #606557, `python3Packages.dbus-idle`, `dbus-mediaplayer`, `dbus-networkdevices`, `dbus-notification` and `xlib-hotkeys`, plus `maintainers: add bkbilly`.

It does not evaluate on `master` until the last three are in. I'll rebase as they merge and mark it ready then.

Notes for review:

- the `fingerprint` module is not supported, because `adafruit-circuitpython-fingerprint` is not in nixpkgs yet;
- there is no NixOS module here. lnxlink runs per user, so it will come as a home-manager module.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570735
base-commit: a2bc81dfa2ad8a28beb277984ff7902f7d24755c
