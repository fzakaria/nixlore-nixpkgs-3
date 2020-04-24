From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs fails: Expected a type, but Hyperlink has kind * -> *
Date: Fri, 24 Apr 2020 12:44:29 +0000
Message-ID: <84563.c618986293@nixpkgs.nixlore.dev>
In-Reply-To: <84563@nixpkgs.nixlore.dev>
References: <84563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84563#issuecomment-618986293
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata 

> Is there some form of CI that would check whether it is compilable and maybe help identifying what broke it?

Not really.

There is @GrahamcOfBorg, which will compile `haskell.compiler.ghcjs` whenever someone sends a PR specifically for it.

There is also [hydra](https://hydra.nixos.org/), which runs builds for the various derivations in nixpkgs, but unfortunately it doesn't run all builds on all PRs (which would be too expensive).  So most people don't have a good idea when different builds break.

(I was planning on linking you to the GHCJS derivations on Hydra, but it is so slow, I'm not actually able to find a good link for you.  If you go to https://hydra.nixos.org/ and type in `ghcjs` to the search box, you might get lucky and it will load for you.  I believe you should be able to use this to go back in time and figure out when the GHCJS builds broke.  Although Hydra's interface doesn't necessarily make this easy.)

There are a few people who watch/review Haskell-related PRs here on nixpkgs, but we're often not too careful about the GHCJS builds.  I don't think any of us use it.

There are also a few other people who often send PRs to the Haskell infrastructure (@Infinisil, @Ericson2314, @matthewbauer, etc), but I am not sure if any of them rely on the GHCJS builds.

I don't have a good solution for how to keep the GHCJS builds healthy, other than someone specifically keeping an eye on it.

------------------------------------------------------

Although if all you're interested in is fixing the immediate build problem, you could try `git bisect`ing your way to the commit responsible for the breakage.  I imagine the GHCJS builds have been working at least in the last couple months or so?
