From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS] Missing after= and requires=/wants= in some systemd units
Date: Sat, 28 Oct 2017 16:40:52 +0000
Message-ID: <30903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30903
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Units that depends on network to properly start (eg. dhcpd4, ssh (configurations with BindAddr configured, openvpn) do not contain proper systemd scheduling such as after= and requires=/wants= and thus fail to start.

Units associated with programs which need IP addresses to be assigned before start should have the following configuration set in `systemd.services.xxx`:
```
requires = [ "network-online.target" ];
after = [ "network-online.target" ];
```
or
```
wants = [ "network-online.target" ];
after = [ "network-online.target" ];
```
See https://www.freedesktop.org/software/systemd/man/systemd.unit.html for relevant configuration.

Note that this started since 17.09 (was previously working on 17.03 with same configuration).

### Steps to reproduce
1. Configure nixos to use systemd-networkd `networking.useNetworkd = true;`
1. For ssh, configure a bindAddr with `services.openssh.listenAddresses = []`
1. Rebuild configuration and reboot machine
1. SSH service fails with "Cannot assign requested address"


## Technical details

* System: NixOS 17.09.1756.c99239bca0 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1756.c99239bca0"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30903
