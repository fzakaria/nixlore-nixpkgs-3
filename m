From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Fri, 28 Jul 2017 14:33:08 +0000
Message-ID: <27688.c318668000@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-318668000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to write a test but I know exactly zero about perl.
```nix
import src/nixpkgs/nixos/tests/make-test.nix

{
  name = "routes";
  machine = {
    networking.useDHCP = false;
    networking.interfaces."eth0" = {
      ip4 = [ { address = "192.168.1.2"; prefixLength = 24; } ];
      ip6 = [ { address = "2001:1470:fffd:2097::"; prefixLength = 64; } ];
      ipv6Routes = [
        { address = "fdfd:b3f0::"; prefixLength = 48; }
        { address = "2001:1470:fffd:2098::"; prefixLength = 64; nextHop = "fdfd:b3f0::1"; }
      ];
      ipv4Routes = [
        { address = "10.0.0.0"; prefixLength = 16; }
        { address = "192.168.2.0"; prefixLength = 24; nextHop = "192.168.1.1"; }
      ];
    };
    virtualisation.vlans = [ ];
  };

  testScript = ''
    my $ipv4Table = <<'END';
    10.0.0.0/16 scope link 
    192.168.1.0/24 proto kernel scope link src 192.168.1.2 
    192.168.2.0/24 via 192.168.1.1 
    END

    my $ipv6Table = <<'END';
    2001:1470:fffd:2097::/64 proto kernel metric 256 pref medium
    2001:1470:fffd:2098::/64 via fdfd:b3f0::1 metric 1024 pref medium
    fdfd:b3f0::/48 metric 1024 pref medium
    END

    $machine->start;
    $machine->waitForUnit("network.target");
    $machine->succeed("ip -4 route list dev eth0 | head -n3") eq "$ipv4Table";
    $machine->succeed("ip -6 route list dev eth0 | head -n3") eq "$ipv6Table";
    $machine->succeed("systemctl stop network-addresses-eth0");
    $machine->succeed("ip -4 route list dev eth0 | head -n-3") eq "";
    $machine->succeed("ip -6 route list dev eth0 | head -n-3") eq "";
  '';
}
```
How do I make an assertion?
