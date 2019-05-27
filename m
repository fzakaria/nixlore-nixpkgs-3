From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document: bridged nixos-container to get IP via DHCP
Date: Mon, 27 May 2019 20:06:11 +0000
Message-ID: <62131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62131
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to spawn a nixos-container that gets an IP via DHCP in the same network as my notebook (as it was connected to the same switch).

This works with VMs in VirtualBox using the "Bridged Adapter" setting.

How can i achieve that using nixos-container?

A documentation would be great!

https://nixos.org/nixos/manual/index.html#ch-containers

It currently only explains NAT, but i want to access the container from the network using it's own IP.

### Steps to reproduce

I tried
```
  networking.bridges = {
    br0 = {
      interfaces = [ "enp0s31f6" ];
    };
  };

  networking.networkmanager.unmanaged = [ "interface-name:vb-*" ];

  containers = {
    target0 = {
      autoStart = true;
      config = targetConfig;
      privateNetwork = true;
      hostBridge = "br0";
      #localAddress = "192.168.0.100/24";
    };
  };
```
Inside container config:
```
...
{ boot.isContainer = true;
  networking.useDHCP = mkForce true;
  networking.firewall.enable = false;
...
```
With this config, my notebooks network stops working and the container has a link local address.
```
[root@ethmoid:~]# nixos-container run target0 -- ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: eth0@if114: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 3a:0b:9c:e6:ee:8c brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet 169.254.129.65/16 brd 169.254.255.255 scope global noprefixroute eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::380b:9cff:fee6:ee8c/64 scope link 
       valid_lft forever preferred_lft forever
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.03.172657.cdec6217d98 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172657.cdec6217d98, nixos-hardware, nixos-unstable-19.09pre180241.971b731fc18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62131
