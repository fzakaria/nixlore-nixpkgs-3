From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network interface no longer configured by DHCP (17.09)
Date: Sat, 14 Oct 2017 09:17:55 +0000
Message-ID: <30405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30405
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I upgraded a system from 17.03 to 17.09.
I replaced the interface name enp3s0 with ens3 in the configuration and ran `nixos-rebuild switch --upgrade`. I then rebooted the system.

Statically configured IPv6 is working fine but dhcpcd.service is not started resulting in no IPv4 configured on the ens3 interface.

At first I thought it might be the same as mentioned in #30395 but in that case dhcpcd.service is started and fails where on my system dhcpcd.service is not started at all.

I tried to explicitly configure DHCP for the interface but without any effect ( `networking.dhcpcd.enable` as well as `networking.interfaces.ens3.useDHCP`)

### Steps to reproduce
```
  networking = {
    hostName = "somehostname";
    domain = "some.tld";
    defaultGateway6 = { address = "fe80::1"; interface = "ens3"; };
    interfaces = {
      ens3 = {
        ip6 = [ { address = "2a01:4f8:YYYY:XXXX::2"; prefixLength = 64; } ];
      };
    };
    firewall = {
      allowPing = true;
      allowedTCPPorts = [ 80 443 8448 3478 3479 5349 5350 ];
      allowedUDPPortRanges = [ { from = 50000; to = 51000; } ];
    };
  };

```



## Technical details

* System: 17.09.1547.2231575a7d (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1547.2231575a7d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30405
