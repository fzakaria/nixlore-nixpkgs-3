From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 05 Feb 2021 16:01:34 +0000
Message-ID: <87903.c774123157@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-774123157
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually tried quite hard to get this working recently [here](https://github.com/alexarice/all-agda)

That's really cool! When reading through it I was wondering why you've created your own index instead of reusing https://github.com/agda/package-index. Is there a particular reason? Maybe `package-index` has an impractical format?

> If I remember correctly the main issues were that it wasn't immediately clear what was the latest version for some packages

Some packages have proper releases with tags. For those, it should be possible to figure out the latest version automatically by looking at the directory structure. But for those with no tags and just commit hashes, we can only fix a particular hash. That, or get our hands real dirty and do git hackery (i.e. looking up the date of the rev and compare that). I think fixing a particular hash is better for starters.

Like that it's not much better than doing it all by hand, but:
1. It's still easier to e.g. roll back and forth between different versions (because the index lists them all)
2. there is a single source of truth, i.e. the whole community agrees on which versions are relevant
3. maybe with time and prodding, agda library devs will acknowledge the usefulness of releasing versions, and start doing it

> and there also seemed to be no way to figure out what what packages worked with each versions.

I would have said, simply chose the latest (building) version of everything, and those packages that don't build with these dependencies are marked as broken, and an issue should be created upstream. Getting a compatible package set doesn't come for free, and we'll have to prod the community constantly to fight the bitrot. But I think it's a great service to the community because everyone is notified of breakages soon, and actively maintained packages stand out.

That means we have to have some mechanism that allows us to override the automatically generated nix files, similar to how it works in Haskell.
