From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] connman: 1.33 -> 1.34
Date: Tue, 02 May 2017 02:55:52 +0000
Message-ID: <25425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25425
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to version 1.34.

###### ChangeLog

**ver 1.34**:
- Fix issue with recognizing bonding interfaces.
- Fix issue with adjtimex usage for kernel clock tuning.
- Fix issue with IP configuration on dual configuration.
- Fix issue with service ordering via PreferredTechnologies.
- Fix issue with Bluetooth state changes before disconnection.
- Fix issue with WiFi connected flag after disconnection.
- Fix issue with handling WiFi service disconnect reason.
- Fix issue with memory leak for WiFi Display information.
- Fix issue with callbacks after WPS disconnection.
- Fix issue with potentially leaking addrinfo memory.
- Fix issue with handling of malformed HTTP response.
- Fix issue with error handling when enabling Tethering.
- Fix issue with nameserver and search domain ordering.
- Fix issue with updating nameservers after DNS changed.
- Fix issue with updating nameservers during address change.
- Fix issue with updating timeservers during address change.
- Fix issue with order of subnet and router DHCP options.
- Fix issue with socket creating and bind latency for DHCP.
- Add support for DHCP Vendor Class ID configuration setting.
- Add support for configuration for service online check handling.
- Add support for additional 802.1X certificate options.
- Add support for automatically detecting root NFS.
- Add support for nftables based firewalls.
- Add support for new Wireless Daemon (iwd).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25425
base-commit: 207a0af06a22f5c209b58477a2bcd27069b0d1cc
