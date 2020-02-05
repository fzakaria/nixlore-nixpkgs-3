From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Wed, 05 Feb 2020 13:38:39 +0000
Message-ID: <77507.c582411034@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-582411034
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> verify all the various permutations

Let's be real here, nobody really verifies anything in Nixpkgs before it gets merged into master, unless it is a very small scope change to a package you yourself use. Problems are usually found by users after the changes go into master. Occasionally by automated tests run by Hydra.

Diffs between the outputs of `nix-env -qaP` do help, but if your change touches a large number of packages almost nobody ever rebuilds everything (I did when doing `doCheckByDefault` changes, which took months of CPU build time).

> Disk space still is much cheaper compared to the the additional time maintainers have when having to think about and verify all the various permutations

Firstly, it's not only disk, but also RAM, because all those shared libraries are _shared_, which is the whole point.

Secondly, it depends on your requirements. If you force this design decision you'll just force out anyone who can't have that much disk and RAM. E.g. most single-board ARM devices.

So, I'd say this is a tradeoff that needs to be discussed in general. I'm not aware of the official policy here. Before this fashionable zeal of removing useful stuff from Nixpkgs started I felt like a the general policy was the reverse one: merging derivations that could be merged. /cc @Ericson2314 on this point.

That is to say, I think changing this policy needs an RFC.

> I heard multiple complaints about how complicated things currently are, and really don't see this a valid argument, sorry.

Links to discussions? I don't see what exactly is complicated there, all those variables do is influence a bunch of `configureFlags` and some lists of patches. The only exception is build system change of firefox version 58, which did add some complexity there, but the good thing is: _you just don't need to touch those parts_ and everything will work out. In fact, if people really do complain, we could make a more general version of `common.nix` that would use different drivers for versions before 58 and after to hide that part, but I don't really see the point, in my experience with that derivation, I had a problem with that part once and after I learned _not to touch those parts_ those problems simply evaporated.


> complexity and #79115

In fact, I think your #79115 actually _adds_ complexity: you can't really simplify `common.nix`, because you can't remove "enough" (and what you do remove will get reintroduced back the next time icecat updates anyway), but you add complexity with all the aliases and stuff.
