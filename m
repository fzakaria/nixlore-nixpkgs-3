From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WireGuard with Networkd: netdev could not be created: Operation not supported
Date: Sun, 24 Feb 2019 11:50:01 +0000
Message-ID: <51874.c466766731@nixpkgs.nixlore.dev>
In-Reply-To: <51874@nixpkgs.nixlore.dev>
References: <51874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51874#issuecomment-466766731
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loading the kernel module indeed fixes this.  See example below

@fpletz I think we can close this one. Perhaps we can add this config to the NixOS wiki?
```nix
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...}:

{
  name = "wg";

  nodes = {

    machine =
      { config, pkgs, lib, ... }:{
        boot.extraModulePackages = [ config.boot.kernelPackages.wireguard ];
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
