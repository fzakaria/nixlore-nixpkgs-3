From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages: init dbus-idle, dbus-mediaplayer, dbus-networkdevices, dbus-notification and xlib-hotkeys
Date: Wed, 23 Dec 2026 17:37:55 +0000
Message-ID: <606557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606557
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split these packages out of #570735 at the request of GaetanLepage, who asked for smaller, scoped PRs. The dbus-* packages go together here, as suggested in the review.

#570735 adds [lnxlink](https://github.com/bkbilly/lnxlink), a Home Assistant MQTT agent for Linux. lnxlink uses these packages for its idle, media, wifi, notify and keyboard hotkey modules.

All five packages come from the upstream author, @bkbilly, who agreed to be listed as a maintainer. The first commit adds that entry. All five are marked for Linux only.

Each package is a small `buildPythonPackage` on top of `jeepney` (the dbus-* ones) or `python-xlib` (xlib-hotkeys). Each one has a `pythonImportsCheck`. `dbus-notification` runs its tests with `pytestCheckHook`. The other four set `doCheck = false`, because upstream ships no test suite.

`xlib-hotkeys` needs one `postPatch`. Its `pyproject.toml` pins the build backend to `setuptools~=68.0.0` and `wheel~=0.40.0`, versions from 2023. Nothing in the build needs those pins, and nixpkgs checks build dependencies, so the patch relaxes them to what is available.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606557
base-commit: 8bc1023622935ac93b3ff02a9a540dff7aa10890
