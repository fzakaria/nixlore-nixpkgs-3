From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 09 Aug 2018 15:15:29 +0000
Message-ID: <43795.c411793725@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-411793725
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I always thought that's exactly why Nix is so cool with static linking, you can always check build time dependency graph and see what were all the inputs for the final executable.

That would include build tools though. But it's probably a good estimation

> I feel this is a good example why nixpkgs needs use-flags (#12877).

I think overlays can give us everything that use flags could. I originally thought use flags would be the solution but coordinating between packages seems to be too complicated. Instead, we can just have an official static overlay that knows all of the individual package flags. This gives us a lot more power in what we build.

> All-static nixpkgs isn't viable because a metric ton of packages won't support static-only linkage.

Maybe a subset of nixpkgs though? I am mainly thinking of "core" libraries here - things that would take a really long time to rebuild if you did it yourself. It could be the equivalent of release-small.nix.
