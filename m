From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: ensureUsers should allow "with grant option"
Date: Wed, 13 Mar 2019 22:18:53 +0000
Message-ID: <50403.c472628302@nixpkgs.nixlore.dev>
In-Reply-To: <50403@nixpkgs.nixlore.dev>
References: <50403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50403#issuecomment-472628302
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did not know this existed, out of sheer interest, may I ask about your use case for this?
Where I work we have a specific database admin role which is supposed to be the gatekeeper of access for other developers. We've only relatively recently started migrating servers to NixOS so I didn't want to shake things up too much by telling the database admins I could take care of granting access for them. I needed to grant the database admins access to create accounts and great access to others and I found out NixOS couldn't do this for me.

The syntax of how this would look is the real challenge. An awesome part of NixOS is that it hides implementation details from the user. With my pending PR to add ensureUsers to postgresql I think we should really strive for this. I'm not completely happy with my current user interface because the implementation details between pgsql and mysql differ and I haven't hidden that from the user (yet?).

> Maybe a solution would be to move from the comma-separated permission string to an actual permission list, or better an enum to typecheck for spelling mistakes.

I think you might have a good idea with a list of enums as we could then abstract between pgsql and mysql for a common user interface. I'm not a pgsql guy at all, I just wanted to see parity between the two databases and also have a declarative way to create pgsql databases (in order to cleanup module code and get rid of some root access in preStart scripts). We'll need someone with some pgsql expertise to help on this I assume. You're interested in working on the mysql side in part at least?
