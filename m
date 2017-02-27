From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild test removing IP addresses from bridge
Date: Mon, 27 Feb 2017 15:06:05 +0000
Message-ID: <23241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23241
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A bridge with configured IP address loses it when running `nixos-rebuild switch` with another bridge config. I guess it is some dependency error, as after a reboot the bridge gets back its IP address. Not using networkd.

### Steps to reproduce

Add to your configuration.nix
```
    networking.bridges.test = { interfaces = [ ]; };
    networking.interfaces.test = {
     ip4 = [ { address = "192.168.42.42"; prefixLength = 24; } ];
    };
```
Run `nixos-rebuild switch`, reboot. The bridge "test" gets an IP address assigned.

Add anything to the `interfaces` parameter of the bridge config.  Run `nixos-rebuild switch`. The bridge no longer has an IP.

## Technical details

* System: nixos-unstable (branched off a week ago from 183eeb3c0fdac8de3146aedaa6028b474f96db6f for work on a module, can test from upstream if need be)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23241
