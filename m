From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: Can't connect to VPN
Date: Wed, 03 Jul 2019 18:44:11 +0000
Message-ID: <64259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64259
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When i try to connect to a VPN, just a red (!) appears. In the syslog, i see this messages:
```
Jul 03 20:35:15 ethmoid .wingpanel-wrap[14609]: VpnMenuItem.vala:93: An VPN is being connected but not active.
Jul 03 20:35:15 ethmoid NetworkManager[961]: <error> [1562178915.1812] vpn-connection[0xf9e0b0,770884c2-9503-45eb-9a05-f0e30d5a31c1,"CyberGhost",0]: Failed to request VPN secrets #3: No agents were available for this request.
Jul 03 20:35:15 ethmoid .wingpanel-wrap[14609]: VpnMenuItem.vala:93: An VPN is being connected but not active.
```
I tried 2 OpenVPN VPNs that worked in the past on Mac OS X (as it was named so) and elementary OS and also one vpnc.

Not sure if the problem is related to Pantheon desktop or NetworkManager. Do VPNs work on GNOME?

cc @worldofpeace

### Steps to reproduce

My config: https://github.com/davidak/nixos-config/tree/master/machines/ethmoid

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.49, NixOS, 19.03.172866.4649b6ef4b5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172979.8634c3b6199, nixos-hardware, nixos-unstable-19.09pre183392.83ba5afcc96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64259
