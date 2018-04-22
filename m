From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 22 Apr 2018 12:55:17 +0000
Message-ID: <39329.c383379573@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-383379573
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this might break initrd networking if you have custom stage 1 code containing hard coded references to `eth0` etc. 

Definitely an issue for 18.03. But I think we can make this change on master even without `configVersion`. Unstable means that things may break, and for 18.09 we would document it in the release notes.

There's also an alternative (ugly) solution that leaves stage 1 unchanged: issue an extra `udevadm trigger -s; udevadm settle` restricted to net subsystem at the start of stage 2 before starting `systemd`. Would work but we don't really want to call udev 3 times in 2 boot stages...

Edit: Making `systemd-networkd.service` require and wait for `systemd-udev-settle.service` will do and is less ugly.
