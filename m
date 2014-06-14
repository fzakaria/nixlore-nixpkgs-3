From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 14 Jun 2014 06:05:25 +0000
Message-ID: <2821.c46079621@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46079621
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know, having a uid registry for daemon users is totally doable, we
don't have millions of daemons in nixpkgs.

So create a list of users and uids in a uids.nix file, which you amend for
every added service, with numbers in the high 32 bit range.

Those could be overridden if needed, and everything is declarative.

Regular users still need uids, and that is not a big deal imho.
On Jun 14, 2014 7:49 AM, "Mathnerd314" notifications@github.com wrote:

> Ok, I tried to do that with my first post but I guess it grew out of hand;
> hopefully this one is shorter.
> - Normal UID/GID management (like in other distros, similar to before
>   #1076 https://github.com/NixOS/nixpkgs/pull/1076) has the advantage
>   of fitting in with traditional distro management styles. So the tooling is
>   there, the API's / software understands it, etc. We could just revert
>   #1076 https://github.com/NixOS/nixpkgs/pull/1076 or change
>   mutableUsers=true to be more like the previous behavior (use useradd, allow
>   missing uid's/gid's, etc.) But it leaves some corner cases hanging around
>   and isn't "the NixOS way".
> - Fixed UID/GID management, with "normal" assignment conventions,
>   doesn't really work unless we can make that convention NixOS-global. The
>   current convention, as enforced by #1076
>   https://github.com/NixOS/nixpkgs/pull/1076 and mutableusers=false
>   behavior, is unsustainable
>   https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-35409911.
>   Hashing could theoretically salvage it, but UID's are only 32 bits and e.g.
>   system ID's are typically <1000, so AFAICT there's no way to make it
>   actually work.
> - Random UID/GID assignment is its own convention, so it does "work"
>   in terms of implementability. The main issue is that it means the UID's
>   have to change every time you re-activate to test that things are working,
>   which requires chown'ing the entire filesystem every reboot, which is slow.
>   There are probably ways to skip this or make it faster, but that same
>   effort could be invested in the next option.
> - Assigning everything uid 0 is another implementable convention, and
>   it has the virtue of being consistent so there's no chown'ing needed.
>   However, general *nix wisdom considers running everything as root to be a
>   Bad Thing™, so it needs a lot of caution and extra configuration options to
>   make certain that getting rid of uid's doesn't also get rid of the security
>   rules that uid's enforced.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46079387.
