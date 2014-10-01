From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Wed, 01 Oct 2014 00:06:20 +0000
Message-ID: <2079.c57401881@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-57401881
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. I'm only interested in destructive updating, because
some cloud providers like DO don't provide the ability to run custom
images. So I'm guessing when this process is ready, I can just run a
program and change an Ubuntu into a NixOS?

On 1/10/2014 9:01 AM, aszlig wrote:

> @wmertens https://github.com/wmertens: |nixos-generate-config| and
> |nixos-install| are in |<nixpkgs>| as well, so you can build them on a
> non-NixOS system. Also, I wouldn't go the |nixos-rebuild| route,
> because we essentially just need a store path to the new NixOS system,
> so something like |nix-build -E 'import <nixpkgs/nixos> {
> configuration = ./foo/bar; }.system'| should be sufficient. For
> retaining the partition layout, it's enough to just write a boot
> loader(-entry) to point to the kernel/initrd store paths and move away
> the old system in |postMountCommands|.
>
> @CMCDragonkai https://github.com/CMCDragonkai: The long-term goal is
> to have a way to rollback to the existing OS in case something goes
> wrong, maybe by tar'ing (because we want to retain file permissions)
> everything except the kernel and modified initrd it into a store path
> so that it can easily be garbage-collected. But for the first
> implementation I'm aiming for destructive operation only, essentially
> wiping out the current system and create a new partition layout.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-57396357.

##

Founder of Polycademy & SnapSearch
http://polycademy.com
https://snapsearch.io
+61420925975
