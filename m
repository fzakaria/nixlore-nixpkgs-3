From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Thu, 23 Jan 2020 17:07:42 +0000
Message-ID: <72580.c577776690@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-577776690
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread Thanks for the reply. I was following this: https://nixos.org/nixos/manual/index.html#sec-container-networking to set NAT.

Below is the related configurations for my container:
```
privateNetwork = true;
hostAddress = "192.168.88.26";
localAddress = "192.168.88.27";
   
networking.nat.enable = true;
networking.nat.internalInterfaces = ["ve-hydrahead"];
networking.nat.externalInterface = "eno1";
```
And `ifconfig` (on host) gives
```
eno1: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.86.27  netmask 255.255.255.0  broadcast 192.168.86.255
        ...
lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        ...

ve-hydrahead: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.88.26  netmask 255.255.255.255  broadcast 0.0.0.0
        ...

veth996287f: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet6 fe80::98d9:a7ff:fe10:551b  prefixlen 64  scopeid 0x20<link>
        ...
vethba6a70a: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet6 fe80::1042:1cff:fe4e:1550  prefixlen 64  scopeid 0x20<link>
        ...
```
