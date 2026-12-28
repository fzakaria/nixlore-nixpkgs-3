From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/i2c: add displays.enable option, use it in dux-shell and ddccontrol
Date: Mon, 28 Dec 2026 22:33:09 +0000
Message-ID: <608695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228223309.fY6RvvLavi0w-RiR8iNUWojBvvcpGN7vTKBsyfLOigE@z>

Programs that control external monitors, such as `ddcutil`, only need the i2c buses that monitors are connected to. However, `hardware.i2c.enable` opens every i2c bus to locally logged-in users. This can include the SMBus that the memory modules are connected to. The manual of `i2cset` warns that a wrong write there can leave the system unbootable.[^1]

[^1]: https://manpages.debian.org/unstable/i2c-tools/i2cset.8.en.html#WARNING

This PR adds an option that only opens the buses of PCI graphics cards:
```nix
hardware.i2c.displays.enable = true;
```
The option installs the udev rule shipped by `ddcutil`, which gives access to locally logged-in users. `hardware.i2c.enable` is unchanged and still needed for SSH users, non-root daemons and other buses.

`programs.dux-shell` and `services.ddccontrol` now enable this option instead of `hardware.i2c.enable`, since they use i2c only to control monitors.

I tested the following on an `x86_64-linux` laptop with Intel graphics:

- The rule opens the 14 buses of the graphics card but not the SMBus or the bus of the touchpad.
- With only those 14 buses accessible, `dms`, `ddcutil`, `ddcutil-service` and `ddccontrol` without its daemon find an external monitor and read its brightness.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608695
base-commit: b6a23e28c6b9282220f73efe73ca1cb489a07894
