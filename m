From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-specific systemd patch makes tmpfiles.d unreliable
Date: Tue, 28 May 2019 10:08:38 +0000
Message-ID: <47550.c496453359@nixpkgs.nixlore.dev>
In-Reply-To: <47550@nixpkgs.nixlore.dev>
References: <47550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47550#issuecomment-496453359
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system upgrade is not required but I am working on this as part of the upgrade (and an ongoing effort to remove more custom patches from systemd). So the behavior will likely only change with 19.09 (or the unstable equivalent).

Right now I am trying to figure out how to make the migration without breaking everyone's NixOps deployments.

We had a bit of a discussion on #nixos-dev last night and adding an additional (required) option to the `autoLuks` modules seems like the best approach so far. I am going to work on a NixOps PR today. Will crosslink once it is ready.

The issue with automagically adding the mount option to all the fstab entries is that we can not tell which of them depends on an `autoLuks` managed device. NixOS usually uses UUIDs for disks and there can be many layers of indirections we don't know of (LUKS, RAID, ZFS, …).

With a new mandatory `autoLuks.<name>.mountPoint` option we could ensure that people add the respective mountpoints to the autoLuks module and THEN we can (with higher chances of success) add the `_netdev` option to that path.
