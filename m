From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Container on bridge on bond on NIC don't has networking connection
Date: Tue, 02 Jul 2019 04:39:26 +0000
Message-ID: <64099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64099
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Container has no network connection.

It get no IP from DHCP and can't ping the networks gateway.

### Steps to reproduce

```
  networking = {
    hostName = "nas";
    domain = "lan";

    bonds.bond0 = {
      interfaces = [ "enp6s0" "enp7s0" ];
      driverOptions = {
        mode = "balance-rr";
        miimon = "100";
      };
    };

    bridges.br0 = {
      interfaces = [ "bond0" ];
    };

    interfaces.br0.ipv4.addresses = [ { address = "10.0.0.4"; prefixLength = 8; } ];

    nameservers = [ "10.0.0.1" ];
    defaultGateway = { address = "10.0.0.1"; interface = "br0"; };

    firewall = {
      enable = true;
      allowPing = true;
      allowedTCPPorts = [ 80 139 443 445 5000 5001 8080 8384 9000 9001 31416 19999 22000 25565 ];
      allowedTCPPortRanges = [ { from = 4000; to = 4007; } ];
      allowedUDPPorts = [ 137 138 ];
    };

    useDHCP = false;
  };
```

Networking on host works. I can connect via SSH and ping the gateway.

Only the started containers have no connection.

```
let
  targetConfig = import ../gvm-test-target-container/configuration.nix;
  target = {
    autoStart = true;
    config = targetConfig;
    privateNetwork = true;
    hostBridge = "br0";
  };
in
{
...
  containers = {
    # some magic code that is the equivalent to
    # target1 = target;
    # target2 = target;
    # ...
  } // attrsets.genAttrs (map (i: "target${toString i}") (lists.range 1 10)) (_: target);
```

container config:

```
{ config, lib, pkgs, ... }:

{ boot.isContainer = true;
  networking.useDHCP = lib.mkForce true;
  networking.firewall.enable = false;

  services = {
    openssh.enable = true;
    dnsmasq.enable = true;
    nginx.enable = true;
  };

  users.users.admin = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    password = "admin";
  };

}
```

## Workaround

I found this solution: https://superuser.com/a/1211915

When i set this manually and restart the container, networking works.

`echo 0 > /proc/sys/net/bridge/bridge-nf-call-iptables` (default is 1)

So when this is needed in this case, it should be set by NixOS automatically!

(I don't have this problem without the additional bond layer)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173021.fe797e0adef (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173021.fe797e0adef, nixos-unstable-19.09pre184290.460136f8a3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64099
