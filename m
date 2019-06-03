From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Mon, 03 Jun 2019 04:45:53 +0000
Message-ID: <62325.c498111240@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#issuecomment-498111240
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that seems to prevent to start client interfaces properly. Having it applied, it did properly start the server interface, but several client interfaces do show up as started as well but there's no ping/connection possible.

`wg show` does show it as up.
`ip addr show` does list the interface
But when pinging the wg server through that wg client interface results in nothing and also ssh doesn't work.
```
interface: wg_hb
  public key: [....]
  private key: (hidden)
  listening port: 38581
```
```
7: wg_hb: <POINTOPOINT,NOARP,UP,LOWER_UP> mtu 1420 qdisc noqueue state UNKNOWN group default qlen 1000
    link/none 
    inet 10.100.200.2/32 scope global wg_hb
       valid_lft forever preferred_lft forever
```
```
● wireguard-wg_hb.service - WireGuard Tunnel - wg_hb
   Loaded: loaded (/nix/store/lamj7yglpzp1h83yx7yxb5nnvzq4qivh-unit-wireguard-wg_hb.service/wireguard-wg_hb.service; enabled; vendor preset: enabled)
   Active: active (exited) since Mon 2019-06-03 06:39:16 CEST; 12min ago
  Process: 4243 ExecStart=/nix/store/4gjzpinpamy8zs0xdbnmdafhvd7hrfpm-unit-script-wireguard-wg_hb-start (code=exited, status=0/SUCCESS)
 Main PID: 4243 (code=exited, status=0/SUCCESS)

Jun 03 06:39:13 servi systemd[1]: Starting WireGuard Tunnel - wg_hb...
Jun 03 06:39:16 servi systemd[1]: Started WireGuard Tunnel - wg_hb.
```
```
ping 10.100.200.7 
PING 10.100.200.7 (10.100.200.7) 56(84) bytes of data. ^C               
--- 10.100.200.7 ping statistics ---                                                                                         
10 packets transmitted, 0 received, 100% packet loss, time 9227ms
```
And on the server side:
```
interface: wg_hb
  public key: [...]
  private key: (hidden)
  listening port: 51820

[...]

peer: [...]
  endpoint: [...]:51115
  allowed ips: 10.100.200.2/32
  latest handshake: 1 hour, 11 minutes, 53 seconds ago
  transfer: 39.62 MiB received, 2.60 GiB sent
```
That was before I run `nixos-rebuild boot --upgrade` with Unstable Small channel and then did reboot.

Edit:

It seems the problem is with the generated unit file. If it's a wg client, there doesn't seem any reference to the wg server in it:

/nix/store/4gjzpinpamy8zs0xdbnmdafhvd7hrfpm-unit-script-wireguard-wg_hb-start
```
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
modprobe wireguard



ip link add dev wg_hb type wireguard

ip address add 10.100.200.2/32 dev wg_hb

wg set wg_hb private-key /nix/store/83pnx2jmkdx6y0qy28c2glzhbypcgkjf-wg-key 

ip link set up dev wg_hb
```
On a different machine, that isn't upgraded yet to latest code, the generated unit file looks like this:
```
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
modprobe wireguard



ip link add dev wg_home type wireguard

ip address add 10.200.0.2/32 dev wg_home

wg set wg_home private-key /nix/store/8z5f4b0b9rdwjzzga1i0015m0ni7a1xx-wg-key 

wg set wg_home peer [...] endpoint [....]:51820 persistent-keepalive 25 allowed-ips 10.200.0.0/24

ip link set up dev wg_home

ip route replace 10.200.0.0/24 dev wg_home table main
```
So, the difference is that `wg set ... peer ....` and `ìp route ....` are missing.
