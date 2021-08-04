From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Wed, 04 Aug 2021 11:45:10 +0000
Message-ID: <59863.c892590509@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-892590509
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we could really go with the plan I previously proposed:
> 
> * [Removes zfs from only the "new_kernel" installer variants #59863 (comment)](https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-536208982)
> 
> And deprecate the "unqualified" iso names. We could go with that scheme _without producing all variants_. E.g. produce only "lts+zfs", but (try to) produce "latest+zfs", and produce "latest+none".

Isn't that identical to having only latest that includes zfs if `zfs.meta.isBroken == false`?

If we wanted to improve UX it would print that ZFS is disabled, but that seems like a separate step.
