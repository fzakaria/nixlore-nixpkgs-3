From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: L2TP VPN "Cannot create run-dir " / how to restart network-manager with the latest derivations
Date: Mon, 09 Oct 2017 04:51:25 +0000
Message-ID: <30147.c335066470@nixpkgs.nixlore.dev>
In-Reply-To: <30147@nixpkgs.nixlore.dev>
References: <30147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30147#issuecomment-335066470
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum apparently I was doing thg wrong (might be because it was installed in my user profile too), network-manager seems to correctly restart now.
I've updated the recipe (https://github.com/teto/nixpkgs/tree/l2tp) to make sure that it networkmanager_l2tp uses /var/run instead of nix/store/f7bpngi5igcgsydlwhvbh7ryw5fk5zcf-NetworkManager-l2tp-gnome-1.2.8/var/run. It was also complaining that it could not read/write/etc/**secrets" so I also added "--sysconfdir=/etc" to the configure flags.
Now networkmanager_l2tp complains on nixos-rebuild of:
```
 /nix/store/d4yib20lqn7krrqmm0wwbwjxjfa78xqp-coreutils-8.28/bin/mkdir -p '/etc/dbus-1/system.d'
/nix/store/d4yib20lqn7krrqmm0wwbwjxjfa78xqp-coreutils-8.28/bin/mkdir: cannot create directory '/etc/dbus-1/system.d': Permission denied
```
The makefile contains:
`dbusservicedir = $(sysconfdir)/dbus-1/system.d`
thing is I don't know much about systemd and I don't know where this folder should go in nixos :(
