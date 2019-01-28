From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup configuration creates borg-repo before filesystems are mounted
Date: Mon, 28 Jan 2019 15:47:20 +0000
Message-ID: <54747.c458183320@nixpkgs.nixlore.dev>
In-Reply-To: <54747@nixpkgs.nixlore.dev>
References: <54747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54747#issuecomment-458183320
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `RequiresMountsFor` helps here, because that gets checked when the unit starts up, while this directory creation happens at activation time, before systemd starts at all. It might at least mean the unit fails noisily (when that filesystem can't be mounted because the activation script has dirtied its mountpoint) rather than writing to the wrong filesystem, which would be an improvement.

I guess we can't put directory creation in `ExecStartPre` because `RequiresMountsFor` is checked before any of the precommands run, right?

Marking the mountpoint as boot critical (by setting `neededForBoot`) would fix this by ensuring it gets mounted before activation runs at boot, but then (AIUI) boot will fail outright if the filesystem can't be mounted, which is not a good tradeoff if (e.g.) you keep your backups on a removable drive that is only sometimes connected.

The entry in `ReadWritePaths` could be made optional, but in that case I don't think the borg service has any way of creating it, because creating the directory in the first place requires writing to its containing directory.

My inclination would be to move this out of activation entirely and instead make it a one-shot unit that runs after `local-fs.target` and before any of the `borgbackup` units run; this is the approach used by the `gitolite` and [`ipfs`](https://github.com/NixOS/nixpkgs/blob/0576b0236940a69118c3cb1ab6406792185c7c1a/nixos/modules/services/network-filesystems/ipfs.nix#L229) services, ensuring that the directory is created after local filesystems are mounted but before service startup.

As an added bonus, this would let `borg init` run as part of this unit, rather than needing to be conditionally run inside the backup script itself.
