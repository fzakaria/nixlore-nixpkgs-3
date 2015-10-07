From: "mrqwer88" <mrqwer88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS as guest in openVZ container.
Date: Wed, 07 Oct 2015 13:06:57 +0000
Message-ID: <10271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10271
X-GitHub-Login: mrqwer88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.

I try to run nixoOS in container in OpenVZ 6.

```
nixos-version 
15.09.563.f120b1d (Dingo)
```

https://nixos.org/wiki/Install_NixOS_as_OpenVZ_guest too old.
OpenVZ on node use venet, but I cannot configure it with nixos.

If up network manaul - it work good

```
ifconfig venet0  127.0.0.1 netmask 255.255.255.255
ifconfig venet0:0 $IP
ip route add default  dev venet0
echo "nameserver 8.8.8.8" >> /etc/resolv.conf
```

But via configure.nix I cannot up it correct.
network.nix - 

```
{ config, lib, pkgs, ... }:
{
  networking = {
      hostName = "nixos0.example.org";
      nameservers = ["8.8.8.8" "8.8.4.4"];
      interfaces = [ {
          name = "venet0";
          ipAddress = "127.0.0.1";
          prefixLength = 32;
      } ];
      #{
      #    name = "venet0:0";
      #    ipAddress = "$IP";
      #    prefixLength = 32;
      #}];
      localCommands =
        ''
          ifconfig venet0:0 $IP
          ip route add default  dev venet0
        '';
  };
}
```

With "venet0:0" block systemd freeze on network-link-venet0:0.service start.
With this config it correctly up venet0 and hostname.
But resolv.conf, route and venet0:0 it not set.
And nixos-rebuild test/switch show errors only about systemd-sysctl.service, systemd-vconsole-setup.service (https://bugs.openvz.org/browse/OVZ-6172 ).

Can you help with this problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10271
