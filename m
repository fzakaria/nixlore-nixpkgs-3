From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nordvpn: add gui.enable option
Date: Mon, 14 Dec 2026 04:31:52 +0000
Message-ID: <602182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602182
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214043152.EefCXiahX5tryF0Wl8_h40TmwDKs3guQ-TG8O1MFpzo@z>

`nordvpn-gui` is a Flutter app that needs OpenGL drivers to start. Without them, the GUI fails to launch.

This PR adds `services.nordvpn.gui.enable` (default `true`). When enabled, the module installs `nordvpn-gui` and sets `hardware.graphics.enable = true`. Set it to `false` for a CLI-only setup without the GUI or graphics stack, which suits headless machines.

Existing users keep the GUI. Their systems now also enable graphics drivers.

Also in this PR:
- NixOS tests for both settings: GUI installed with graphics enabled, and GUI absent with graphics disabled. The GUI launch check confirms the first screen renders.
- Release notes for `gui.enable` and for Meshnet, which an earlier change omitted.

Assisted-by: Claude Code (Claude Sonnet 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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


----

- Verified `nordvpn-gui` is present with the default value of `services.nordvpn.gui.enable`
- Verified setting `services.nordvpn.gui.enable = false` removes `nordvpn-gui`
- Verified connecting over all three protocols (NordLynx, OpenVPN, NordWhisper) via CLI and GUI (where supported), on both `x86_64-linux` and `aarch64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602182
base-commit: 53ba3bed150c639b5097974b3c6216985b7b47eb
