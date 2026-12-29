From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linphone: fix startup crash with QT_STYLE_OVERRIDE
Date: Tue, 29 Dec 2026 16:09:20 +0000
Message-ID: <608988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608988
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229160920.aZybMz9N9jzGls5XB-VAtx-Lk8KsfSY5WiTpHfkbeR4@z>

Linphone can abort during startup when `QT_STYLE_OVERRIDE` is set to a Qt widget style that does not provide a corresponding Qt Quick Controls QML module. This can be reproduced on NixOS with `qt.style = "adwaita"`, which sets `QT_STYLE_OVERRIDE=adwaita`.

When initializing the notification components, Linphone fails to load `NotificationReceivedMessage.qml` and calls `abort()`.
```
fish: Job 1, 'linphone' terminated by signal SIGSEGV (Address boundary error)
```
```
  module "adwaita" is not installed
```
Unset `QT_STYLE_OVERRIDE` in the Qt wrapper to allow Qt Quick Controls to select its default style. Similar workarounds are already used by [nheko](https://github.com/NixOS/nixpkgs/blob/308ef9b958cee53e3494ef98c5ac83665671def3/pkgs/by-name/nh/nheko/package.nix#L99-L101) and [mcpelauncher-ui-qt](https://github.com/NixOS/nixpkgs/blob/308ef9b958cee53e3494ef98c5ac83665671def3/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix#L50-L55). Tested with Linphone 6.2.4 on both Wayland and X11.

Assisted-by: Pi, OpenAI GPT-6.3 Astra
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608988
base-commit: 6ed7fb7e7d20f39b8f22c4eb2c8aaf14b26484c2
