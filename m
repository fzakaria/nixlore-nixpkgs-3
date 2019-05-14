From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Tue, 14 May 2019 23:52:10 +0000
Message-ID: <61509.c492452061@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492452061
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is is closer to https://github.com/triton/triton stance: remove python2, GTK2 and let's try to live with it.

Please don't misrepresent my position: I've already said that not every package series should have this policy applied, for example PostgreSQL, which maintains 5 years of major versions and has an associated 5 packages, which I also help maintain. There's nothing inherently wrong with maintaining old packages, even for a long time, but there's no need to keep around things that are almost certainly *useless*.

Basically, GTK2 and Python2 also have vastly larger dependency and usage footprints, making them *simply more useful to keep around* in the long run. The associated maintenance cost is simply more justifiable. (Although, you're in for some bad news, because there's been active discussion recently about removing Python 2 or minimizing it/replacing it with Pypy). LLVM, on the other hand, a major package with many dependencies -- has nearly *seven* different major versions, and 3 of them have a total of 4 or 5 reverse dependencies total which are all probably pretty slim, and almost *all* of those packages are outdated pieces of software. It has a costly build cycle and a complex build expression which must be maintained. Some packages have more users than others, but in any case, this simply isn't a good use of maintainer resources, or compute time when they are barely used, and, IMO, we should seek to prune them where appropriate.

They're completely different categories of packages, and we do not need to keep literally everything that has been added in history to nixpkgs. Please try actually addressing the substance of my points and thinking over cases rather than blanket replying to them.

> But the problem is such a Linux distro has 2 users no contributors besides the founders.

Trite retorts or whatnot aren't a response I care for, nor consider at all when actually talking about issues of this nature and writing patches for them.

If you have actual points that address the core complaints in my issues, then please lay them out. If you simply think it's nice that old packages sit there -- that's also fine! There's nothing really wrong with thinking that, but I will still actively seek to remove old packages lest actual justifiable technical reasons pop up, in all honesty, or I'm significantly outweighed on this position (but there is supporting momentum to remove old LLVM packages anyway, see https://github.com/NixOS/nixpkgs/issues/44372)
