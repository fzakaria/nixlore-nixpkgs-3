From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Mon, 21 Oct 2019 14:53:03 +0000
Message-ID: <66300.c544552024@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#issuecomment-544552024
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also do not feel very good regarding merging this.

There are the obvious reasons stated above. Additionally I am not feeling well with putting more scripted networking into NixOS. We are already at a point where trying to keep things going while moving the system forward becomes painful (think e.g. the default route issue with scripted networking vs. systemd-networkd, networking in initramfs, …).

We need a coordinated long-term effort to fix things up first.

I also wouldn't merge this as is because we have no way to verify it without running it on a machine and testing it manually. We are trying to sell some kind of "route everything through VPN by just flipping this switch" feature but aren't setup to verify that it will continue working. Ontop of that the wireguard maintainer clearly stated that we shouldn't be merging this without having a closer look at how and what  wg-quick implements.

Following up with that @grahamc wrote just above we should probably downgrade this to a draft.
