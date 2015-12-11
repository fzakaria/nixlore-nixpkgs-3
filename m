From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Fri, 11 Dec 2015 16:27:24 +0000
Message-ID: <11557.c163981468@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163981468
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I guess many would be fine with that but sadly this is not doable nor is this the current state. Everyone owns the copyright for their contributions and these aren't transferable to Eelco just by naming only him in the `COPYING` file (some countries laws completely prohibit this).

**If I got nothing wrong this is the tl;dr:**
- DCO/CLA would come closest to Eelco/Foundaion owns everything but then everyone needs to sign a contract and I don't think that anyone would like this
- just having Eelco in the `COPYING` might be wrong due @silverhook:

> @hrdinka, don’t assume that there are no implications and pitfalls following the current state of the project. For starters, the way things are set up right now, if anyone looks at it outside GitHub, it looks like @edolstra holds the copyright in the whole repo – which, since no-one assigned him the rights, is not true [1]. Also it’s not unambiguous whether the all the nix expressions that don’t mention any licence are either a) under the COPYING found in the root folder or b) under full copyright (of an unknown author) [2].

simple way of fixing these two problems ([1], [2]) would be:
- explain in `COPYING` that many people do hold copyright of the code and tell were to find these 
- either add a copyright notice in every file (not so funny) (fixes [1] [2]) or
- a `AUTHORS` file containing all contributors (just fixes [1])

hope I got this right @silverhook :)

Concerns are that a `AUTHORS` file might be out of date soon. However we just have to update it for new contributors. A bot like mention-bot could monitor new PRs and ask people to add themselves to this file if they aren't in their yet. If that would fix this problem I would be happy to supply one.

Further it kinda feels wrong replacing Eelco in `COPYING`. But maybe we could let him in there and just add the "nixos team" as well?
