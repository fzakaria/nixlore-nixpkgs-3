From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] IPv6 containers and NAT
Date: Fri, 06 Feb 2015 23:08:26 +0000
Message-ID: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following #4917, I updated the containers and NAT modules to support IPv6:
- Allow to define an IPv6 host and local address for a container.
- Support IPv6 port forwarding in NAT configuration.

Here's an example `configuration.nix` I use with these features:

``` nix
{ config, pkgs, ... }:

{
  networking = {
    firewall.allowedTCPPorts = [ 80 ];

    nat = {
      enable = true;
      internalInterfaces = ["ve-+"];
      externalInterface = "enp0s3";

      forwardPorts = [
        { sourcePort = 80; destination = "192.168.100.2:80"; }
      ];

      forwardIPv6Ports = [
        { sourcePort = 80; destination = "[fc00::2]:80"; }
      ];
    };
  };

  containers = {
    web = {
      autoStart = true;

      privateNetwork = true;
      hostAddress = "192.168.100.1";
      localAddress = "192.168.100.2";
      hostIPv6Address = "fc00::1";
      localIPv6Address = "fc00::2";

      config = { config, pkgs, ... }: {
        networking.firewall.allowedTCPPorts = [ 80 443 ];

        services.httpd = {
          enable = true;
          adminAddr = "admin@example.com";
        };
      };
    };
  };
}
```

I'm not sure about the options naming, sometimes it's `IPv6`, sometimes `ipv6` or `ip6`, or just adding `6` to the option name (`defaultGateway6`).

There's also a lot of copy/paste with only `s/iptables/ip6tables/` in `nat.nix`, I'd appreciate input on how to factorize this.
###### Todo
- [x] Make this feature optional, according to `networking.enableIPv6` and a new option `networking.nat.enableIPv6`.
- [x] Unify `forwardIPv6Ports` and `forwardPorts` (determine whether to call iptables or ip6tables depending on the destination address).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6208
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
