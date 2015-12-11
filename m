From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Fri, 11 Dec 2015 00:12:14 +0000
Message-ID: <11557.c163792563@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163792563
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka, don’t assume that there are no implications and pitfalls following the current state of the project. For starters, the way things are set up right now, if anyone looks at it outside GitHub, it looks like @edolstra holds the copyright in the whole repo – which, since no-one assigned him the rights, is not true. Also it’s not unambiguous whether the all the nix expressions that don’t mention any licence are either a) under the `COPYING` found in the root folder or b) under full copyright (of an unknown author).

One of the issues is what this pull request is trying to solve: getting the **right** of an author and a copyright holder (two different persons in this case) **to be properly attributed**. …then we – and here I have to carry much of the blame – veered off into the much broader issue of how to handle copyright and licences properly in a project.

Also, don’t confuse the inbound and outbound licence. All those things about DCO, FLA, CAA, CLA etc. are **inbound licences** – under which licence the project gets and can use your contributions (i.e. it’s upstream). What you’re talking about here is the **outbound licence** – the licence that the project as a whole is being offered under to the public (i.e. its downstream). I hope it will be helpful in the future at least.

Personally, I think it makes a lot of sense to keep “nixpgks” under a lax licence such as MIT/BSD. We are talking about “simple” nix expressions / packaging scripts, not complex code. Also there is little damage if anyone forks those and continues to distribute them under a proprietary licence.

IMHO, again, since we’re talking about a repository of packages in a distro and these usually have:
- one (or few) contributor per package; and
- a maintainer per package (or group of packages); and
- packages (nix expressions) are very independent of each other and self-contained; and
- one package (nix expression) spans one (or very few) file(s)

it would be **easiest if everyone just adds their name into the copyright header of the nix expression file** they contribute to and that the file mentions or points to the licence.

(the whole DCO, CLA etc. stuff would make a lot more sense for Nix and/or other tools where the collaboration is much more intense and copyrights are more intertwined)

P.S. I’m really sorry for the long posts – I tried really hard to summarise as shortly is possible matter that otherwise takes several articles and books.
