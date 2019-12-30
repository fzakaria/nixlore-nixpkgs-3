From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.ipv6.x86_64-linux fails blocking nixos channels
Date: Mon, 30 Dec 2019 16:47:10 +0000
Message-ID: <76710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76710
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/108819057

```
Global addresses can be obtained, pinged, and reached via http
client: waiting for success: [ `ip -o -6 addr show dev eth1 scope global -tentative -temporary | wc -l` -eq 1 ]
client # [   14.204119] dhcpcd[732]: eth1: Router Advertisement from fe80::5054:ff:fe12:102
router # [   25.581308] radvd[649]: [Dec 30 10:00:44] radvd (649): IPv6 forwarding on interface seems to be disabled, but continuing anyway
router # [   27.281146] nscd[705]: 705 checking for monitored file `/etc/netgroup': No such file or directory
client # [   27.793566] nscd[716]: 716 checking for monitored file `/etc/netgroup': No such file or directory
server # [   28.025739] nscd[715]: 715 checking for monitored file `/etc/netgroup': No such file or directory
error: action timed out
(912.84 seconds)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76710
