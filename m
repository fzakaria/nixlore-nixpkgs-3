From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iproute2's buildFlags do not reference the derivation
Date: Wed, 08 Mar 2017 02:38:30 +0000
Message-ID: <23625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23625
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, iproute2's confdir points to the conventional confdir, which doesn't exist in NixOS. Config will be generated in the store, but at runtime it will look for conf in /etc/iproute2. An easy fix would be to prepend $(out) to [ assignment in the line here.](https://github.com/NixOS/nixpkgs/blob/08d1f28818cd4518f96f838bd0d99df9d0b8c9e9/pkgs/os-specific/linux/iproute/default.nix#L37) turning this:
``` nix
  buildFlags = [
    "CONFDIR=/etc/iproute2"
  ];
```
into this:
``` nix
   buildFlags = [
      "CONFDIR=$(out)/etc/iproute2"
   ];
```
### Steps to reproduce

Declare/Install iproute2, add a table to rt_tables (or any arbitrary configuration that belongs in /etc/iproute2 on a regular linux environment):
``` nix
   nixpkgs.config.packageOverrides = pkgs:
     {
       iproute = pkgs.stdenv.lib.overrideDerivation pkgs.iproute (attrs: {
         postInstall = ''
           echo 21 eth0 >> $out/etc/iproute2/rt_tables
           echo 22 eth1 >> $out/etc/iproute2/rt_tables
         '';
         });
     };
```
Note iproute does not have a postInstall phase declared currently, so there is no need to retrieve it with ${attrs.postInstall}

Then run the following to observe the binary looking for config in the wrong place:
``` bash
strace ip route add default via 172.29.1.1 table eno1
```
The route, ip address, and interface name are all arbitrary to repro, just ask to amend some routing table that isn't stock.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.1821.0cb2838 (Flounder)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.7

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.1821.0cb2838"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23625
