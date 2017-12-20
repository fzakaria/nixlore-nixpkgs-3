From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set buildInputs in nix-shell env
Date: Wed, 20 Dec 2017 14:43:00 +0000
Message-ID: <32821.c353080819@nixpkgs.nixlore.dev>
In-Reply-To: <32821@nixpkgs.nixlore.dev>
References: <32821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32821#issuecomment-353080819
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn’t know about that, sounds like a horrible solution. Suddenly every build tool knows about every other build tool 😟.

I think we've been back and forth about this before. I see what you're saying, but let me counter: Nix is set up like a build server; cabal is just using it like one!

It's better than this situation:

> the necessary search paths to be configured with Cabal so that these paths are recorded in the generated package config files

This only works because of a bug in cabal that the package config cache is not invalidated when the environment changes. And when the cache is finally invalidated, it breaks the cache regeneration. Finally, when cabal projects are enabled by default, it probably won't work at all because the cache invalidation bug will be fixed.

> Since there’s now multiple people who independently requested picking up the shell environment, maybe it’s time to find a compromise that works for both use cases?

Overlays?
