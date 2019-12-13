From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Fri, 13 Dec 2019 12:23:59 +0000
Message-ID: <75389.c565423119@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-565423119
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the bug in the screen locker https://github.com/iwamatsu/slim/issues/4

I think this should be closed by 48d25b6969c1f36fe6b505f7eb308cb1771d9d2b of slim-ng, but at the moment I wouldn't recommend using slimlock anyway, it's very far from what a proper screen locker (like physlock) should be doing.

IMHO, the code there needs a good reorganization before those issues can be fixed in a sane manner (e.g., currently slimlock copy-pastes a bunch of code from app.cpp, uhg!).

> * issues mentioned by @jtojnar 

Those are fixed.

> Can we port this to the python driver? https://github.com/NixOS/nixpkgs/issues/72828

Out of scope of this PR.

> Can slim-ng support `default` or soon to be [`sessionDefault`](https://github.com/NixOS/nixpkgs/pull/53843)?

That needs more research. The cursory look didn't help. Hopefully, this is not blocking?

> slim -> slim-ng

I'm not sure what you want here. Renaming the nixos module seems rather strange. Even if slim-ng would diverge wildly from slim I would rather keep the same module and add an option there to select between packages, since they would do essentially the same thing.

Moreover, since, at this moment, slim-ng is just slim with less bugs I would vote against renaming the package attribute too. Why add an alias when you can skip it?

> core review

Sure, if somebody wants to do it, feel free. But, in general, the code there is rather messy so don't blame me for something I didn't do, please. With slim-ng v1.3.8 I did my best without, hopefully, breaking anything.
