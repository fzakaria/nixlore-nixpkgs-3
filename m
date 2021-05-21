From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Fri, 21 May 2021 15:39:06 +0000
Message-ID: <85073.c846042229@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-846042229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been common in the past for some units to fail upon activation after a nixos-rebuild switch, which is why I wasn't concerned about avoiding every instance of it. Of course it shouldn't be happening to every user of NixOS, which it appears this does.
I've tried this out and while I can reproduce it happening when switching, it also isn't mounted without the service, and I can't see any hint as to why it might already be. On a subsequent switch that does nothing but enable the unit, no such failure is observed. Unfortunately I can't seem to get auditd to pick up the mount syscalls, so I'm currently a bit stumped as to why it happens. I will however open a PR to introduce a condition that checks if the persistent store is already mounted at that location, so noone else who upgrades in the future sees the associated noise (and has to wonder whether their system is now broken).
