From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 09 Aug 2018 12:07:38 +0000
Message-ID: <43795.c411734989@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-411734989
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, I like being able to see what dependencies a package is using at runtime. With static builds, tools like nix why-depends won’t show your dependencies.

I always thought that's exactly why Nix is so cool with static linking, you can always check build time dependency graph and see what were all the inputs for the final executable.

why-depends you can still use if you recompile dynamically, but I don't see how this could be useful for statically linked executables that get stripped down due to code elimination during linking. If the executable does end up depending on something due to Nix, then you'll see it with `why-depends` anyway.
