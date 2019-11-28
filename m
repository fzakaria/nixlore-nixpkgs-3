From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd is started before mac addresses are set
Date: Thu, 28 Nov 2019 11:35:16 +0000
Message-ID: <74471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
dhcpcd is started before mac addresses are set. This leads to dhcp configuration of the interface not working properly (wrong IPv6 link-local address, fails to obtain dhcp lease until dhcpcd is restarted).

**To Reproduce**
Steps to reproduce the behavior:
1. set `networking.interfaces.foo.macAddress = "...";`
2. set `networking.interfaces.foo.useDHCP = true;`

**Expected behavior**
The dhcpcd service should start after the mac address was configured.

**Screenshots**

```
Nov 28 12:05:55 haumea systemd[1]: Starting DHCP Client...
Nov 28 12:05:55 haumea dhcpcd[1547]: dev: loaded udev
Nov 28 12:05:55 haumea dhcpcd[1547]: no valid interfaces found
Nov 28 12:05:55 haumea dhcpcd[1547]: no valid interfaces found
Nov 28 12:05:55 haumea dhcpcd[1547]: DUID 00:04:00:00:00:00:00:00:00:00:00:00:ac:1f:6b:7c:d0:c2
Nov 28 12:05:55 haumea dhcpcd[1547]: isolated: IAID 7f:8a:c2:68
Nov 28 12:05:55 haumea dhcpcd[1547]: isolated: adding address fe80::58a5:7fff:fe8a:c268
[...]
Nov 28 12:05:55 haumea x8ck7ix7clqakgn9kiwm4crvzjqa34z5-unit-script-network-link-isolated-start[1660]: Configuring link...
Nov 28 12:05:55 haumea x8ck7ix7clqakgn9kiwm4crvzjqa34z5-unit-script-network-link-isolated-start[1660]: setting MAC address to 14:5b:e1:00:00:0a...
Nov 28 12:05:55 haumea x8ck7ix7clqakgn9kiwm4crvzjqa34z5-unit-script-network-link-isolated-start[1660]: bringing up interface... done
[...]
Nov 28 12:05:55 haumea dhcpcd[1547]: isolated: rebinding lease of 172.16.144.7
Nov 28 12:05:56 haumea dhcpcd[1547]: isolated: soliciting an IPv6 router
Nov 28 12:06:00 haumea dhcpcd[1547]: isolated: probing for an IPv4LL address
Nov 28 12:06:00 haumea dhcpcd[1547]: isolated: DHCP lease expired
Nov 28 12:06:00 haumea dhcpcd[1547]: isolated: DHCP lease expired
Nov 28 12:06:00 haumea dhcpcd[1547]: isolated: soliciting a DHCP lease
Nov 28 12:06:05 haumea dhcpcd[1547]: isolated: using IPv4LL address 169.254.48.174
Nov 28 12:06:05 haumea dhcpcd[1547]: isolated: adding route to 169.254.0.0/16
Nov 28 12:06:05 haumea dhcpcd[1547]: isolated: adding default route
Nov 28 12:06:05 haumea dhcpcd[1547]: forked to background, child pid 1731
Nov 28 12:06:05 haumea systemd[1]: Started DHCP Client.
Nov 28 12:06:08 haumea dhcpcd[1731]: isolated: no IPv6 Routers available
[... ran "systemctl restart dhcpcd"]
Nov 28 12:07:49 haumea dhcpcd[1731]: received SIGTERM, stopping
Nov 28 12:07:49 haumea dhcpcd[1731]: isolated: removing interface
Nov 28 12:07:49 haumea systemd[1]: Stopping DHCP Client...
Nov 28 12:07:49 haumea dhcpcd[1731]: isolated: deleting address fe80::58a5:7fff:fe8a:c268
Nov 28 12:07:49 haumea dhcpcd[1731]: isolated: deleting route to 169.254.0.0/16
Nov 28 12:07:49 haumea dhcpcd[1731]: isolated: deleting default route
Nov 28 12:07:49 haumea dhcpcd[1731]: dhcpcd exited
Nov 28 12:07:49 haumea systemd[1]: dhcpcd.service: Succeeded.
Nov 28 12:07:49 haumea systemd[1]: Stopped DHCP Client.
Nov 28 12:07:49 haumea systemd[1]: dhcpcd.service: Consumed 71ms CPU time, received 0B IP traffic, sent 224B IP traffic.
Nov 28 12:07:49 haumea systemd[1]: Starting DHCP Client...
Nov 28 12:07:49 haumea dhcpcd[1761]: dev: loaded udev
Nov 28 12:07:49 haumea dhcpcd[1761]: DUID 00:04:00:00:00:00:00:00:00:00:00:00:ac:1f:6b:7c:d0:c2
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: IAID e1:00:00:0a
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: adding address fe80::165b:e1ff:fe00:a
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: soliciting an IPv6 router
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: soliciting a DHCP lease
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: offered 172.16.144.7 from 172.16.144.3
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: ignoring offer of 172.16.144.7 from 172.16.144.2
Nov 28 12:07:49 haumea dhcpcd[1761]: isolated: probing address 172.16.144.7/20
Nov 28 12:07:55 haumea dhcpcd[1761]: isolated: leased 172.16.144.7 for 86400 seconds
Nov 28 12:07:55 haumea dhcpcd[1761]: isolated: adding route to 172.16.144.0/20
Nov 28 12:07:55 haumea dhcpcd[1761]: isolated: adding default route via 172.16.144.1
Nov 28 12:07:55 haumea dhcpcd[1761]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
Nov 28 12:07:55 haumea dhcpcd[1761]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
Nov 28 12:07:55 haumea dhcpcd[1761]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
Nov 28 12:07:55 haumea systemd[1]: Started DHCP Client.
Nov 28 12:07:55 haumea dhcpcd[1761]: forked to background, child pid 1818
Nov 28 12:08:03 haumea dhcpcd[1818]: isolated: no IPv6 Routers available

```

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.0, NixOS, 20.03.20191125.89b2c0b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20191022_9cac895`
 - channels(root): `"nixos-20.03pre202991.57cf4eb83bc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- networking
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74471
