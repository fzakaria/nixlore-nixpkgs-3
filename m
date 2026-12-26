From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] keychron-udev-rules: stop exposing key presses through hidraw
Date: Sat, 26 Dec 2026 14:39:59 +0000
Message-ID: <607658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607658
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226143959.ESioMjkK_vs0yXXKO7NtJDz7uSu-vqYnUVf4fn3KWK0@z>

`keychron-udev-rules` gives the user of the active session access to every raw HID interface of every Keychron device connected over USB. On keyboards, this includes the interfaces that carry key presses, so any process of that user can record what is typed, including passwords.

QMK keyboards do not need this rule. Since #517243, `qmk-udev-rules` opens only their QMK-specific interfaces, including the one for configuration. I confirmed this on a Q6 Max over USB.

The rule was added in #477609 to make Keychron Launcher work with the M5 mouse, which the current QMK rules do not cover. This PR limits it to the configuration interface of the M5 8K and of the wireless receiver it uses. I do not own an M5, so I took the interface details from [keychron-battery-dkms](https://github.com/csutcliff/keychron-battery-dkms) and [mouser_rs](https://github.com/linuxgirltech/mouser_rs/blob/HEAD/devices/keychron-m5-8k.device).

@zh4ngx, could you test Launcher with the new rule? Please also mention whether yours is the 1K or the 8K version, because I found no USB ID for the 1K one and the rule may not cover it.

Other Keychron devices without a QMK configuration interface, such as the M6 mouse connected by cable, lose access to Launcher until someone adds them to the list.

The second commit enables `doInstallCheck`, without which `udevCheckHook` did not run. The third adds the release note that #517243 was missing.

I plan to backport both this and #517243 to 26.11, where `qmk-udev-rules` still opens every raw HID device.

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607658
base-commit: 743573ec5ce53769232928e472cedb8c3910a6d5
