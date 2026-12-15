From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/facter: remove per-interface DHCP configuration
Date: Tue, 15 Dec 2026 14:55:53 +0000
Message-ID: <602801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602801
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215145553.BHoKl4rVPYVcXiUpViKytnjsdjaB7spmVQ-lXZ8fROI@z>

The Facter networking module sets `networking.interfaces.<name>.useDHCP = lib.mkDefault true` for each network interface in the report. NixOS implements its networking options with scripted networking or systemd-networkd. With the default `networking.useDHCP = true`, both already enable DHCP on Ethernet and Wi-Fi interfaces, so the entries add nothing there. They also cause problems:

- With systemd-networkd, each entry creates a `40-<name>` network that takes precedence over the generic `99-ethernet-default-dhcp` and `99-wireless-client-dhcp` networks. Wi-Fi therefore loses the route metric of 1025 that makes Ethernet preferred (#495271).
- NetworkManager and ConnMan set `networking.useDHCP = false`. dhcpcd still starts for every interface whose `useDHCP` is true, so it runs next to them on every detected interface.
- The module's `networking.useDHCP = lib.mkDefault true` conflicts with the `lib.mkDefault false` that `networking.ifstate` sets, so enabling IfState alongside facter fails evaluation.
- Like any `networking.interfaces` entry, they add `proxy_arp` and `use_tempaddr` sysctls for each interface. If systemd-sysctl runs before an interface appears, it logs a warning for each of them.

nix-community/nixos-facter-modules@cb2d8603ea added the entries to follow `nixos-generate-config`. From 22.05 to 25.05, that tool set only `networking.useDHCP = lib.mkDefault true` and wrote the per-interface options as comments. Since 25.11 it writes no DHCP settings.

This PR removes the `networking.interfaces` entries and the `networking.useDHCP` default together with `hardware.facter.detected.dhcp.enable` and `hardware.facter.detected.dhcp.interfaces`. Setting either option now fails evaluation with a pointer to `networking.interfaces.<name>.useDHCP`.

Systems that set `networking.useDHCP = false` but want DHCP on some detected interfaces now need `networking.interfaces.<name>.useDHCP = true` for them. Under systemd-networkd, WWAN modems and other interfaces that are neither Ethernet nor Wi-Fi need the same even with `networking.useDHCP = true`.

I evaluated a configuration with a facter report listing `enp0s31f6` and `wlan0`:

| Configuration | Before | After |
| --- | --- | --- |
| Scripted networking | dhcpcd on all interfaces | dhcpcd on all interfaces |
| Scripted networking, `useDHCP = false` | dhcpcd on `enp0s31f6` and `wlan0` | no dhcpcd |
| NetworkManager | dhcpcd on `enp0s31f6` and `wlan0` | no dhcpcd |
| ConnMan | dhcpcd on `enp0s31f6` and `wlan0` | no dhcpcd |
| systemd-networkd | `40-enp0s31f6`, `40-wlan0` and the generic `99-*` networks | generic `99-*` networks only |
| systemd-networkd, `useDHCP = false` | `40-enp0s31f6` and `40-wlan0` | no networks |
| IfState | evaluation error | evaluates |

Closes: #495271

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602801
base-commit: 6a59296c1cf00f803614f5562e958f280d9d1811
