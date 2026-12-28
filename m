From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.11] keychron-udev-rules: stop exposing key presses through hidraw
Date: Mon, 28 Dec 2026 23:45:12 +0000
Message-ID: <608730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608730
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228234512.gUoLNSKdanttnrQc68-MuBF1iZo7u1Gj3ykmEQ7c-7s@z>

Manual backport of #607658.

`keychron-udev-rules` gives the user of the active session access to every raw HID interface of every Keychron device connected over USB. On keyboards, this includes the interfaces that carry key presses, so any process of that user can record what is typed, including passwords.

QMK keyboards do not need this rule. With #607710, `qmk-udev-rules` opens only their QMK-specific interfaces, including the one for configuration. I confirmed this on a Q6 Max over USB. Both backports are needed to fix the problem, because `qmk-udev-rules` on 26.11 still opens every raw HID device.

The rule was added in #477609 to make Keychron Launcher work with the M5 mouse, which the updated QMK rules do not cover. This PR limits it to the configuration interface of the M5 8K and of the wireless receiver it uses. I do not own an M5, so I took the interface details from [keychron-battery-dkms](https://github.com/csutcliff/keychron-battery-dkms) and [mouser_rs](https://github.com/linuxgirltech/mouser_rs/blob/HEAD/devices/keychron-m5-8k.device).

This is a breaking change for other Keychron devices without a QMK configuration interface, such as the M6 mouse connected by cable. They lose access to Launcher until someone adds them to the list.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608730
base-commit: 679e2175351fa462384e3f6428e2aba633ae4d41
