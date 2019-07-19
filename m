From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Fri, 19 Jul 2019 14:09:06 +0000
Message-ID: <60732.c513242543@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-513242543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so after some more thought, using system users should really be the way forward for all services. This means *not* setting a static uid, and using `isSystemUser = true`, which will automatically allocate an id between `SYS_UID_MIN` and `SYS_UID_MAX` (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/shadow.nix) if and only if the user enables the service.

As a consequence, the number of id's we need doesn't depend on the number of services we have in nixpkgs anymore (as it would with the assigning-static-ids approach), but on the number of services the user has enabled, which won't really grow over time.

The only problem as mentioned already is that the current system user range of 400-499 is a bit on the small side, so this should be extended. And the obvious way to extend this is to go up, increasing `SYS_UID_MAX` to 999 (=`UID_MIN-1`), which is actually the default (see `man login.defs`). This way the range 400-999 can be used.

Are there any migration problems? I don't think so, because first of all, the new range 500-999 is supposed to be unused. The only way to get such uid's was by statically setting them. And even *if* people got uid's in that range with static uid's, it would not be a problem, because the automatic uid selection will only choose an unused uid in the range, which can't be a statically assigned one.

Does anybody have any concerns with this? Ping @edolstra @ryantm 

Implementation notes: The range also needs to be extended in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl
