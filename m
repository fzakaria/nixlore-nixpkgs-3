From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Specified group 'render' unknown
Date: Wed, 15 Aug 2018 17:15:36 +0000
Message-ID: <45071.c413268282@nixpkgs.nixlore.dev>
In-Reply-To: <45071@nixpkgs.nixlore.dev>
References: <45071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45071#issuecomment-413268282
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From systemd README (obtained via `nix-shell -E '(import <nixos> {}).systemd)'` and then run unpackPhase):

> USERS AND GROUPS:
>         Default udev rules use the following standard system group
>         names, which need to be resolvable by getgrnam() at any time,
>         even in the very early boot stages, where no other databases
>         and network are available:
>
>         audio, cdrom, dialout, disk, input, kmem, kvm, lp, render, tape, tty, video

So those groups should probably exist.
