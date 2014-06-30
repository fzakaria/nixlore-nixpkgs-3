From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nixos-rebuild.sh to depend on Nix
Date: Mon, 30 Jun 2014 08:47:06 +0000
Message-ID: <2888.c47507943@nixpkgs.nixlore.dev>
In-Reply-To: <2888@nixpkgs.nixlore.dev>
References: <2888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2888#issuecomment-47507943
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't undestand the issue.  You build the new nix with the new store structure and then build the new nixos-rebuild depending on this new nix.  And then you call the new nixos-rebuild to rebuild the whole system with the new structure.  No need to hack around with dynamic variables like PATH.
> 
> Am I still missing something?

The point is that I had a few store upgrades not at the same time as the
system upgrades (earlier). New Nix will change the entire store 
structure at the first opportunity…

> My point of view: the 64-bit -> 32-bit downgrade unfortunately happened to me, it's not just a theoretical possibility.  It's tricky, because I didn't notice it right away, just days later when I wanted to compile something explicitly for 64-bit and realized that I'm on 32-bit for some reason.  It was kind of hard to figure out what happened. :)

OK, if it is hard to figure out then I guess it is an argument. Schema
version mismatch is very easy to notice, to say the least (and fixing 
is not _that_ hard).
