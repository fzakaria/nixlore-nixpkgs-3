From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Tue, 01 Mar 2016 22:19:08 +0000
Message-ID: <13602.c190932551@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-190932551
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Different proposal**

I think linux long flat file is nice, but maybe there's something better we can think nowadays, and different because of our nixpkgs layout. Also, consider that regexp are not much of any use in our tree because most of stuff is a single file in a directory. 
- Put a `MAINT.md` in a subtree. The first line of the file looks like: "Maintainer: peti". The second line of the file looks like: "Subtree: Haskell Infrastructure", or something like that.
- In the `MAINT.md` you can add other stuff that briefly document how that subtree works in terms of maintenance. It might help other people jump on maintaining that subtree as well, or describe some maintenance design decisions that do not belong to any of our current manuals.
- The little tool would achieve point 1) of the @edolstra proposal by going upwards in the tree until a `MAINT.md` is found, and returning the first line of the file.

I think this will also make us think about subtrees differently: more maintenance-wise than category-wise. Like, why do we have `pkgs/development/compilers/ghc` and `pkgs/development/haskell-modules` ? Maybe we should just forget about "compilers" category being useful to anybody, and put everything under `pkgs/lang-support/haskell` for example.

EDIT: slightly changed the header of the MAINT.md, but that's only a detail of this proposal.
