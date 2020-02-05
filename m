From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Wed, 05 Feb 2020 13:42:35 +0000
Message-ID: <79115.c582412777@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-582412777
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To cite https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-582411034:

>> Disk space still is much cheaper compared to the the additional time maintainers have when having to think about and verify all the various permutations
>
> Firstly, it's not only disk, but also RAM, because all those shared libraries are _shared_, which is the whole point.
>
> Secondly, it depends on your requirements. If you force this design decision you'll just force out anyone who can't have that much disk and RAM. E.g. most single-board ARM devices.
>
> So, I'd say this is a tradeoff that needs to be discussed in general. I'm not aware of the official policy here. Before this fashionable zeal of removing useful stuff from Nixpkgs started I felt like a the general policy was the reverse one: merging derivations that could be merged. /cc @Ericson2314 on this point.
>
> That is to say, I think changing this policy needs an RFC.
>
>> I heard multiple complaints about how complicated things currently are, and really don't see this a valid argument, sorry.
>
> Links to discussions? I don't see what exactly is complicated there, all those variables do is influence a bunch of `configureFlags` and some lists of patches. The only exception is build system change of firefox version 58, which did add some complexity there, but the good thing is: _you just don't need to touch those parts_ and everything will work out. In fact, if people really do complain, we could make a more general version of `common.nix` that would use different drivers for versions before 58 and after to hide that part, but I don't really see the point, in my experience with that derivation, I had a problem with that part once and after I learned _not to touch those parts_ those problems simply evaporated.
>

To the point:

>> complexity and #79115
>
> In fact, I think your #79115 actually _adds_ complexity: you can't really simplify `common.nix`, because you can't remove "enough" (and what you do remove will get reintroduced back the next time icecat updates anyway), but you add complexity with all the aliases and stuff.
