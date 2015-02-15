From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Sun, 15 Feb 2015 09:54:11 +0000
Message-ID: <6208.c74411026@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-74411026
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still searching what's the best way to have IPv6 containers. For sure the NAT solution of this PR works fine, and it's in fact the only solution I could get working for now.

Though I finally have found a way to have a publicly routable IPv6 inside containers, so I'm sharing the config to gather some feedback:
``` nix

{ config, pkgs, ... }: {
  # Just for IPv4.
  networking.nat.enable = true;
  networking.nat.internalInterfaces = ["ve-+"];
  networking.nat.externalInterface = "enp0s3";

  services.openssh.enable = true;
  services.radvd.enable = true;

  services.radvd.config = ''
    interface ve-web {
      AdvSendAdvert on;
      AdvSourceLLAddress on;

      prefix aaaa:bbbb:cccc:dddd::/64 {
        AdvOnLink on;
        AdvRouterAddr on;
      };
    };
  '';

  containers.web = {
    autoStart = true;
    privateNetwork = true;

    # I still enable IPv4 since it's the only way I found to
    # automatically populate </etc/resolv.conf>, but I need to
    # restart the container after boot to get it, otherwise
    # it's empty.
    hostAddress = "192.168.100.1";
    localAddress = "192.168.100.2";

    config = { config, pkgs, ... }: { };
  };
}
```
And the script I run to enable IPv6:
``` sh
# Keep IPv6 autoconfiguration even when enabling forwarding.
sysctl net.ipv6.conf.default.accept_ra=2
sysctl net.ipv6.conf.all.accept_ra=2
sysctl net.ipv6.conf.enp0s3.accept_ra=2

sysctl net.ipv6.conf.default.forwarding=1
sysctl net.ipv6.conf.all.forwarding=1
sysctl net.ipv6.conf.enp0s3.forwarding=1

# Need an IPv6 on container interface.
ip -6 addr add aaaa:bbbb:cccc:dddd::2 dev ve-web

# Container internal IPv6 (autoconfigured thanks to radvd).
ip -6 route add aaaa:bbbb:cccc:dddd:1111:2222:3333:4444 dev ve-web

# Thanks <https://www.ipsidixit.net/2010/03/24/239/>.
sysctl net.ipv6.conf.default.proxy_ndp=1
sysctl net.ipv6.conf.all.proxy_ndp=1
sysctl net.ipv6.conf.enp0s3.proxy_ndp=1

ip -6 neigh add proxy aaaa:bbbb:cccc:dddd:1111:2222:3333:4444 dev enp0s3
ip -6 neigh add proxy aaaa:bbbb:cccc:dddd::1 dev ve-web
```
And the network topology:
```
                 Router
          aaaa:bbbb:cccc:dddd::1
                   |
                 enp0s3
          <autoconfigured ipv6>
                 NixOS
          aaaa:bbbb:cccc:dddd::2
                ve-web
                   |
                 eth0
aaaa:bbbb:cccc:dddd:1111:2222:3333:4444
             Web container
```
Any input on this? The `proxy_ndp` think looks more like a hack to me… and it requires to manually populate the proxy table, however this is currently the only way I found to get public IPv6 inside containers. Have anyone done such a thing before?

---

I also wanted to try with a bridged network (#5857), but I can't find any documentation on how to properly configure a bridge with NixOS… `networking.bridges.br0.interfaces = [ "enp0s3" ];` "works" but I'm loosing IPv4 DHCP (even if I explicitely enable dhcpcd). Concerning IPv6, the container (started with `--network-bridge=br0`, and after running `ip link set host0 up` inside) can ping its host and vice versa, but can't ping any IPv6 address "outside"; the container properly sends neighbour solicitations, and the target replies a proper neighbour advertisment (I can see it from other machines in the network), though the neighbour advertisments don't reach the bridge interface (a tcpdump on NixOS host shows only guest sollicitations but not the advertisment replies, on both `enp0s3` and `br0`), so I'm kinda lost here.

---

In the end I'd like to write a documentation on how to work with IPv6 and NixOS containers (or even integrate this as NixOS configuration options, like for IPv6 NAT), but I need to get this working properly first.
