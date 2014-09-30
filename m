From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Tue, 30 Sep 2014 23:01:24 +0000
Message-ID: <2079.c57396357@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-57396357
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: `nixos-generate-config` and `nixos-install` are in `<nixpkgs>` as well, so you can build them on a non-NixOS system. Also, I wouldn't go the `nixos-rebuild` route, because we essentially just need a store path to the new NixOS system, so something like `nix-build -E 'import <nixpkgs/nixos> { configuration = ./foo/bar; }.system'` should be sufficient. For retaining the partition layout, it's enough to just write a boot loader(-entry) to point to the kernel/initrd store paths and move away the old system in `postMountCommands`.

@CMCDragonkai: The long-term goal is to have a way to rollback to the existing OS in case something goes wrong, maybe by tar'ing (because we want to retain file permissions) everything except the kernel and modified initrd it into a store path so that it can easily be garbage-collected. But for the first implementation I'm aiming for destructive operation only, essentially wiping out the current system and create a new partition layout.
