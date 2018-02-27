From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Tue, 27 Feb 2018 17:06:09 +0000
Message-ID: <35841.c368951373@nixpkgs.nixlore.dev>
In-Reply-To: <35841@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#issuecomment-368951373
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further testing of this PR (namely vlans), I encountered a problem :
```
error: The unique option `systemd.network.networks.40-pLAN.networkConfig.IPv6AcceptRA' is defined multiple times, in `/var/nixpkgs/nixos/modules/tasks/network-interfaces-systemd.nix' and `/var/nixpkgs/nixos/modules/tasks/network-interfaces-systemd.nix'.
```
I think this is because the attribute `systemd.network.networks.40-pLAN` is called multiple times (by the vlan interface and the parent interface for example).

I think this is because if forgot the "override" for both IPv6 related options in `genericConfig` (which anyways should be there).

I tried to add `override`, but then I had the following errors:
```
cannot coerce a set to a string, at /var/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:65:8
```
which as I understand it, is due to the fact that `mkOverride` returns a set.

I have reached the limit of my knowledge about this and I could use the help of someone more versed in the matter to help me.

Thank you.
