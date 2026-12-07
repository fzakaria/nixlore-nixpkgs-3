From: "etrobert" <etrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/networkmanager: write ensureProfiles before NetworkManager starts
Date: Mon, 07 Dec 2026 13:05:32 +0000
Message-ID: <598758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598758
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130532.ZSH8JlduCj99eODPH_wVXxnG0TDGcndsgkciqWKydj8@z>

NetworkManager-ensure-profiles is ordered after NetworkManager.service (since 847a53742c, the fix for #296450). /run/NetworkManager/system-connections is empty at boot, so NetworkManager starts with no declarative profiles, reports startup complete, and NetworkManager-wait-online returns. The profiles only arrive afterwards, through nmcli connection reload. As a result network-online.target doesn't wait for declarative profiles, and connection.wait-device-timeout has no effect on them. I hit this on my machine whose NIC appears about 5s after NetworkManager starts: every unit after network-online.target started without a network.

This PR orders the unit before NetworkManager.service, so the profiles are there when NetworkManager starts. It only reloads when NetworkManager is already running, as before 847a53742c. The ordering avoids the startup race from #296450. The new lateDevice test loads the NIC driver 5s into boot and checks that a unit after network-online.target sees the configured address. It fails on master and passes with this change.

Units that customize ensure-profiles and need NetworkManager running (nmcli in postStart, or an explicit after = [ "NetworkManager.service" ], which now forms a cycle) break, so there's a release note.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/598758
base-commit: 9d5325a9e137ccc90cba01313b13a69d2f153acf
