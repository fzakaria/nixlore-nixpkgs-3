From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed leaveDotGit from fetchgit, since it's broken by design.
Date: Fri, 31 Oct 2014 15:30:14 +0000
Message-ID: <4752.c61277728@nixpkgs.nixlore.dev>
In-Reply-To: <4752@nixpkgs.nixlore.dev>
References: <4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4752#issuecomment-61277728
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future references, the sources of non-deterministicness I've gathered are the following:
- .git/log contains dates
- .git/index contains dates
- .git/hooks contain the nix store path of git
- .git/objects contains any object that exist in the remote repository
- .git/FETCH_HEAD and .git/refs/remotes/origin/master contain the sha of the last commit

That being said, it's completely possible to tweak all this to make it deterministic. Still, I'm kind of tired of that problem and I decided to work around it for nox. I'll still have to resolve it, or find another workaround, for cargo, so I might come back to it a some point.

In the meantime, for simple cases like "git describe", it would probably be simpler to allow the execution of some hook before the .git is removed to run git describe and store the result in the output path (`$NIX_PREFETCH_GIT_CHECKOUT_HOOK` seems to be just that, but I haven't tired it).
