From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Thu, 10 Dec 2015 16:56:37 +0000
Message-ID: <11557.c163686487@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163686487
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure I know that this isn't Google's problem/concern however the need to add someone directly to the`LICENSE` file and not being happy with git-blame is a thing that emerges from their policy and not from and general law or rule.

Adding a `AUTHORS` file generally is a great thing and discussing this is good but I can see how a not up to date file is worse than not having none at all.

> I believe there is no guarantee for .git to be distributed along with the code, is there?

That is why I added this for stuff that does not contain the repo:

> I would create an AUTHORS file containing instructions on how to create the list with git commands. For packaged snapshots without the git repo I would let a script generate the list and replace the AUTHORS file with it's output.

Wouldn't this solve the problem?

> I don't know if it does. It associates every commit with a freeform string and an arbitrary e-mail address neither of which can be changed or updated easily.

As pointed out by @silverhook, you are free to use "artist’s pseudonym". Further you are responsible for what is part of the commit. You can add your name as author as well as another hint in the commit message itself. That this isn't changeable is a good thing. That way you can differ between changing state of your employment. If you do quit google now your old commits will still notice google while new one won't.

Further the `AUTHORS` generator script might only generate copyright information for the one whom code actually is in the particular release.

Let's say you have contributed to nixpkgs-15.09.tar.gz but your stuff got rewritten by someone else in nixpkgs-15.10.tar.gz. If the nixpkgs source you obtained contains the full history (`.git`) you will be able to view all contributors for every single version as well.
