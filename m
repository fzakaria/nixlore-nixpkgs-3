From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Mon, 21 Oct 2019 15:33:49 +0000
Message-ID: <71216.c544571116@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-544571116
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bendlas so how are we going to move forward from here?

Basically, without a Mac, I can't verify the problem, nor the fix, so I might be the wrong person to help get this in.

I'd need to make sure all the necessary work gets done, without being able to do it myself:
- collecting at least a second account of the problem
- creating an upstream ticket
- creating a test script (this could replace a second account)
- integrate into darwin pkgs `wine = wine3 / wine4;`, `meta.platforms`

> Is your stance that this is not going to go into nixpkgs?

My stance is

> I'm all for pinning an older version, if it fixes a problem

I will add that we ship nixpkgs to all users, so the bar should be accordingly high.

Maybe adding a `checkPhase` could help demonstrate the problem during build. What I'm aiming for is, being able to recognize when the pin will be no longer necessary.

I think there was feedback about `meta.platforms` on the [previous ticket](https://github.com/NixOS/nixpkgs/pull/68397#issuecomment-532414378). That might allow the darwin builder to check this PR.

> I'd really like to get off of custom nixpkgs forks at work.

I can recommend overlays. The can replace many fork use cases.
