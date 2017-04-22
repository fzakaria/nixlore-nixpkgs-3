From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sat, 22 Apr 2017 15:34:31 +0000
Message-ID: <22014.c296381206@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-296381206
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try upgrading channel? I think it's fixed in the latest kernel builds.

How can I upgrade the channel?

There isn't seem to be any by default and when I add one, it cannot
unpack the channels.

Tomas

===

[root@nixos:~]# nix-channel --list

[root@nixos:~]# nix-channel --add https://nixos.org/channels/nixos-unstable
nixos

[root@nixos:~]# nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

[root@nixos:~]# nix-channel --update
downloading Nix expressions from
‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre105622.f0fac3b578/nixexprs.tar.xz’...
downloading
‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre105622.f0fac3b578/nixexprs.tar.xz’... [8009/8486
KiB, 1136.6 KiB/s]
unpacking channels...
builder for
‘/nix/store/s8kvq42vx1dxl8d3n5kcsymipw2ahig0-user-environment.drv’
failed to produce output path
‘/nix/store/9vgcjy5xgn2yjclp66k4kpad99npm11c-user-environment’
error: build of
‘/nix/store/s8kvq42vx1dxl8d3n5kcsymipw2ahig0-user-environment.drv’
failed
cannot unpack the channels at /run/current-system/sw/bin/nix-channel
line 169.



[root@nixos:~]# nixos-rebuild switch --upgrade
downloading Nix expressions from
‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre105622.f0fac3b578/nixexprs.tar.xz’...
downloading
‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre105622.f0fac3b578/nixexprs.tar.xz’... [8006/8486
KiB, 1136.5 KiB/s]
unpacking channels...
builder for
‘/nix/store/s8kvq42vx1dxl8d3n5kcsymipw2ahig0-user-environment.drv’
failed to produce output path
‘/nix/store/9vgcjy5xgn2yjclp66k4kpad99npm11c-user-environment’
error: build of
‘/nix/store/s8kvq42vx1dxl8d3n5kcsymipw2ahig0-user-environment.drv’
failed
cannot unpack the channels at /run/current-system/sw/bin/nix-channel
line 169.
