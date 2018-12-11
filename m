From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WireGuard with Networkd: netdev could not be created: Operation not supported
Date: Tue, 11 Dec 2018 15:24:28 +0000
Message-ID: <51874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51874
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to setup WireGuard VPN using Networkd. For some reason, the interface can't be created:
```terminal
…
machine# [    7.745654] systemd-networkd[609]: wg0: netdev could not be created: Operation not supported
…
```
### Steps to reproduce

Here is a NixOS test that reproduces the issue:
```nix
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...}:

{
  name = "wg";

  nodes = {

    machine =
      { config, pkgs, lib, ... }:{
        systemd.network = {
          enable = true;
          netdevs = {
            "10-wg0" = {
              netdevConfig = {
                Kind = "wireguard";
                MTUBytes = "1300";
                Name = "wg0";
              };
              extraConfig = ''
                [WireGuard]
                PrivateKey=EMlybyTmXI/4z311xU9S3m82mC2OOMRfRM0Okiik83o=
                ListenPort=9918

                [WireGuardPeer]
                PublicKey=OhApdFoOYnKesRVpnYRqwk3pdM247j8PPVH5K7aIKX0=
                AllowedIPs=fc00::1/64
                Endpoint=8.8.8.8:32111
              '';
            };
          };
          networks = {
            "40-wg0".extraConfig = ''
              [Match]
              Name=wg0

              [Network]
              DHCP=none
              IPv6AcceptRA=false
              Gateway=fc00::1
              DNS=fc00::53
              NTP=fc00::123

              [Address]
              Address=fe80::3/64

              [Address]
              Address=fc00::3/120
            '';
          };
        };
      };

  };

  testScript = ''
    $machine->waitForUnit("systemd-networkd.service");
    $machine->succeed("ip addr show eth1");
    $machine->succeed("ip addr show wg0");
  '';


})
```
Put it in a file and build it with `nix build -f file.nix`.

Edit: Pinging @fpletz, as he held a [talk at NixCon](https://www.youtube.com/watch?v=us7V2NvsQRA) about this.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(justin): `"nixos-18.03-18.03.133311.5d19e3e78fb, nixos-hardware"`
 - channels(root): `"nixos-hardware"`
 - nixpkgs: `/home/justin/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51874
