From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Sun, 25 Mar 2018 13:00:19 +0000
Message-ID: <36882.c375968825@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-375968825
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we are really trying to decide between an inconvenient default or a dangerous default, my vote is for the inconvenient default.

Good point, I didn't think of that.

> FWIW I've been using both options set to false since at least December on 5 machines, with no issues. I reinstalled two or three of those machines and didn't need to use zfs_force=1 even for the first boot.

So you either exported the pools before booting into the new system, or you didn't change the host id of the new system. As tested by @cleverca22, the default installation procedure includes a host id change and not exporting it so a force import is needed.

So how about this: Disabling force importing by default and **adding something to the installer that reminds the user to export the pool before booting into the new system**. Then we have both the benefits of not causing data loss in all cases but new users still being able to install a ZFS based NixOS without problems.
