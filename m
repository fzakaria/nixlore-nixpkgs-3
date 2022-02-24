From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Thu, 24 Feb 2022 06:32:50 +0000
Message-ID: <63869.c1049538000@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-1049538000
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > "permanent" resolution failures aren't necessarily permanent in the broader sense;
> 
> If your resolver is configured correctly, you should be able to distinguish between "domain record doesnt exist on the internet" and "dont have a responding dns resolver yet".

On the same machine I've got tailscale enabled with enabled Magic DNS. However, in my case was the issue in `dhcpcd` announcing `Started DHCP Client` before it got any real lease and any real default route was set. By default, it looks like `IPv4LL` is enabled:

```
$ journalctl -u wireguard-wg-* -u dhcpcd.service
...
-- Boot 3146884528d2413889e2dd737a596d5a --
Feb 24 06:48:16 cubie systemd[1]: Starting DHCP Client...
Feb 24 06:48:16 cubie dhcpcd[1061]: dev: loaded udev
Feb 24 06:48:16 cubie systemd[1]: Starting WireGuard Tunnel - wg-NET-SERVICE - Key Generator...
Feb 24 06:48:16 cubie systemd[1]: Finished WireGuard Tunnel - wg-NET-SERVICE - Key Generator.
Feb 24 06:48:17 cubie dhcpcd[1061]: enp1s0: waiting for carrier
Feb 24 06:48:17 cubie dhcpcd[1061]: enp1s0: carrier acquired
Feb 24 06:48:17 cubie dhcpcd[1061]: DUID 00:04:b3:0e:32:40:72:ba:11:e3:90:da:38:d5:47:de:e8:31
Feb 24 06:48:17 cubie dhcpcd[1061]: enp1s0: IAID 47:de:e8:31
Feb 24 06:48:17 cubie dhcpcd[1061]: enp1s0: adding address fe80::3ad5:47ff:fede:e831
Feb 24 06:48:17 cubie dhcpcd[1061]: enp1s0: carrier lost
Feb 24 06:48:17 cubie dhcpcd[1061]: enp1s0: deleting address fe80::3ad5:47ff:fede:e831
Feb 24 06:48:17 cubie dhcpcd[1061]: br-grafprom: new hardware address: 4a:eb:b6:12:a5:b1
Feb 24 06:48:17 cubie dhcpcd[1061]: br-grafprom: new hardware address: 9a:b2:37:06:ed:56
Feb 24 06:48:20 cubie dhcpcd[1061]: enp1s0: carrier acquired
Feb 24 06:48:20 cubie dhcpcd[1061]: enp1s0: IAID 47:de:e8:31
Feb 24 06:48:20 cubie dhcpcd[1061]: enp1s0: adding address fe80::3ad5:47ff:fede:e831
Feb 24 06:48:21 cubie dhcpcd[1061]: enp1s0: soliciting an IPv6 router
Feb 24 06:48:21 cubie dhcpcd[1061]: enp1s0: soliciting a DHCP lease
Feb 24 06:48:26 cubie dhcpcd[1061]: enp1s0: probing for an IPv4LL address
Feb 24 06:48:31 cubie dhcpcd[1061]: enp1s0: using IPv4LL address 169.254.101.247
Feb 24 06:48:31 cubie dhcpcd[1061]: enp1s0: adding route to 169.254.0.0/16
Feb 24 06:48:31 cubie dhcpcd[1061]: enp1s0: adding default route
Feb 24 06:48:31 cubie dhcpcd[1061]: forked to background, child pid 2607
Feb 24 06:48:31 cubie systemd[1]: Started DHCP Client.
Feb 24 06:48:31 cubie systemd[1]: Starting WireGuard Tunnel - wg-NET-SERVICE...
Feb 24 06:48:31 cubie systemd[1]: Finished WireGuard Tunnel - wg-NET-SERVICE.
Feb 24 06:48:31 cubie systemd[1]: Started WireGuard Peer - wg-NET-SERVICE - TfEUzOWqz/pGWz7b87jPCNigVYUktXo042w06dIgp1M=.
Feb 24 06:48:31 cubie wireguard-wg-NET-SERVICE-peer-TfEUzOWqz-pGWz7b87jPCNigVYUktXo042w06dIgp1M--x3d-refresh-start[2628]: Name or service not known: `[NET-SERVICE.sk:55251](http://NET-SERVICE.sk:55251/)'
Feb 24 06:48:31 cubie systemd[1]: wireguard-wg-NET-SERVICE-peer-TfEUzOWqz-pGWz7b87jPCNigVYUktXo042w06dIgp1M\x3d-refresh.service: Main process exited, code=exited, status=1/FAILURE
Feb 24 06:48:31 cubie wireguard-wg-NET-SERVICE-peer-TfEUzOWqz-pGWz7b87jPCNigVYUktXo042w06dIgp1M--x3d-refresh-post-stop[2631]: RTNETLINK answers: No such process
Feb 24 06:48:31 cubie systemd[1]: wireguard-wg-NET-SERVICE-peer-TfEUzOWqz-pGWz7b87jPCNigVYUktXo042w06dIgp1M\x3d-refresh.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Feb 24 06:48:31 cubie systemd[1]: wireguard-wg-NET-SERVICE-peer-TfEUzOWqz-pGWz7b87jPCNigVYUktXo042w06dIgp1M\x3d-refresh.service: Failed with result 'exit-code'.
Feb 24 06:48:33 cubie dhcpcd[2607]: enp1s0: offered 192.168.88.154 from 192.168.88.1
Feb 24 06:48:33 cubie dhcpcd[2607]: enp1s0: probing address 192.168.88.154/24
Feb 24 06:48:33 cubie dhcpcd[2607]: enp1s0: no IPv6 Routers available
Feb 24 06:48:38 cubie dhcpcd[2607]: enp1s0: leased 192.168.88.154 for 600 seconds
Feb 24 06:48:38 cubie dhcpcd[2607]: enp1s0: adding route to 192.168.88.0/24
Feb 24 06:48:38 cubie dhcpcd[2607]: enp1s0: changing default route via 192.168.88.1
Feb 24 06:48:38 cubie dhcpcd[2607]: enp1s0: deleting route to 169.254.0.0/16
Feb 24 06:48:38 cubie dhcpcd[2607]: enp1s0: pid 2607 deleted default route via 192.168.88.1
Feb 24 06:53:38 cubie dhcpcd[2607]: enp1s0: adding default route via 192.168.88.1
```

_(In output above the real name was replaced with `NET-SERVICE` for privacy reasons)_

This specific issue was **FIXED BY** disallowing IPv4LL for dhcpcd:

```
  networking.dhcpcd = {
    wait = "ipv4";
    extraConfig = "noipv4ll";
  };
```

Now, dhcpcd is considered to be started only after it has got real ipv4 lease and set default route:

```
-- Boot cad41d179fcd49169c774be69b119c5a --
Feb 24 07:11:23 cubie systemd[1]: Starting DHCP Client...
Feb 24 07:11:23 cubie systemd[1]: Starting WireGuard Tunnel - wg-NET-SERVICE - Key Generator...
Feb 24 07:11:23 cubie dhcpcd[1060]: dev: loaded udev
Feb 24 07:11:23 cubie systemd[1]: Finished WireGuard Tunnel - wg-NET-SERVICE - Key Generator.
Feb 24 07:11:24 cubie dhcpcd[1060]: enp1s0: waiting for carrier
Feb 24 07:11:24 cubie dhcpcd[1060]: enp1s0: carrier acquired
Feb 24 07:11:24 cubie dhcpcd[1060]: DUID 00:04:b3:0e:32:40:72:ba:11:e3:90:da:38:d5:47:de:e8:31
Feb 24 07:11:24 cubie dhcpcd[1060]: enp1s0: IAID 47:de:e8:31
Feb 24 07:11:24 cubie dhcpcd[1060]: enp1s0: adding address fe80::3ad5:47ff:fede:e831
Feb 24 07:11:24 cubie dhcpcd[1060]: enp1s0: carrier lost
Feb 24 07:11:24 cubie dhcpcd[1060]: enp1s0: deleting address fe80::3ad5:47ff:fede:e831
Feb 24 07:11:24 cubie dhcpcd[1060]: br-grafprom: new hardware address: 6e:b1:57:7f:31:bf
Feb 24 07:11:24 cubie dhcpcd[1060]: br-grafprom: new hardware address: 9a:b2:37:06:ed:56
Feb 24 07:11:26 cubie dhcpcd[1060]: enp1s0: carrier acquired
Feb 24 07:11:26 cubie dhcpcd[1060]: enp1s0: IAID 47:de:e8:31
Feb 24 07:11:26 cubie dhcpcd[1060]: enp1s0: adding address fe80::3ad5:47ff:fede:e831
Feb 24 07:11:27 cubie dhcpcd[1060]: enp1s0: soliciting an IPv6 router
Feb 24 07:11:27 cubie dhcpcd[1060]: enp1s0: rebinding lease of 192.168.88.154
Feb 24 07:11:32 cubie dhcpcd[1060]: enp1s0: probing address 192.168.88.154/24
Feb 24 07:11:37 cubie dhcpcd[1060]: enp1s0: leased 192.168.88.154 for 600 seconds
Feb 24 07:11:37 cubie dhcpcd[1060]: enp1s0: adding route to 192.168.88.0/24
Feb 24 07:11:37 cubie dhcpcd[1060]: enp1s0: adding default route via 192.168.88.1
Feb 24 07:11:37 cubie dhcpcd[2655]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
Feb 24 07:11:37 cubie dhcpcd[2655]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
Feb 24 07:11:37 cubie dhcpcd[2655]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
Feb 24 07:11:37 cubie dhcpcd[1060]: forked to background, child pid 2657
Feb 24 07:11:37 cubie systemd[1]: Started DHCP Client.
Feb 24 07:11:37 cubie systemd[1]: Starting WireGuard Tunnel - wg-NET-SERVICE...
Feb 24 07:11:37 cubie systemd[1]: Finished WireGuard Tunnel - wg-NET-SERVICE.
Feb 24 07:11:37 cubie systemd[1]: Started WireGuard Peer - wg-NET-SERVICE - TfEUzOWqz/pGWz7b87jPCNigVYUktXo042w06dIgp1M=.
Feb 24 07:11:40 cubie dhcpcd[2657]: enp1s0: no IPv6 Routers available
```

Although I got it fixed for myself by fixing dhcpcd-IPv4LL culprit, I believe wireguard setup should be more robust and resilient against unstable network configuration. Mainly because bug is present in the default "out of the box" configuration, and user must do some amount of research to mitigate the issue. Also, this will break in future, again, when something else breaks `network-online.target` or some else network instability occurs.
