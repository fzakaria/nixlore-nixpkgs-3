From: "lew" <lew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkmanager: let an unprivileged wpa_supplicant send it signals
Date: Sun, 20 Dec 2026 12:42:34 +0000
Message-ID: <605052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605052
X-GitHub-Login: lew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220124234.VmHy-TPO0kDUU_O4Ogo9gMGG-2z03zyZEvE1RYyO6LM@z>

Fixes #599682. Since #427528, NetworkManager's Wi-Fi P2P device lists no peers, so gnome-network-displays finds no Miracast sinks.

NetworkManager's D-Bus policy only lets root send it arbitrary messages, and the bus applies that to signals too. wpa_supplicant no longer runs as root, so its signals including DeviceFound are dropped. org.freedesktop.DBus.Properties signals are allowed for everyone, which is why normal Wi-Fi still works.

Change: one policy rule letting the wpa_supplicant group send signals only to org.freedesktop.NetworkManager. Also confirmed on real hardware (Intel AX211, Fire TV as Miracast sink).

Testing: the new test nixosTests.wpa_supplicant.networkmanagerP2P fails on master and passes with this change.

Diagnosis and code were done with Claude Code (Claude Opus 5.5 and Claude Fable 5.2), and I reviewed them.

---
Note: Miracast also needs the fix for #599681, which is [a separate PR](https://github.com/NixOS/nixpkgs/pull/605054).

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605052
base-commit: ac9a8a31f68b18c91e4e8ef5aee84a607ed78579
