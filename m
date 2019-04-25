From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rng-tools: 6.6 -> 6.7 and libp11: 0.4.9 -> 0.4.10
Date: Thu, 25 Apr 2019 03:05:15 +0000
Message-ID: <60142.c486502887@nixpkgs.nixlore.dev>
In-Reply-To: <60142@nixpkgs.nixlore.dev>
References: <60142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60142#issuecomment-486502887
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right. I do see your point.
If we follow this to its logical conclusion we can also remove the `? null` default value of the args then?

I've got two arguments that against that:

1. The derivation stands on it's own - you make your conclusion based on the assumption that it's always called with `callPackage` that automatically passes all possible packages. (Can't think of a concrete useful situation when I would do that)

2. It makes it obvious and programmatically checkable which dependencies are needed for which feature. I think that's cool to have. The downside is that we don't actually try to build all combinations of arguments to see whether the checks are correct - so they are an additional burden on the maintainers.

We could offload this discussion into an extra issue for how we want to handle this in general so more people could chime in.

I guess I'm less convinced of my opinion than before and I'm fine with not doing it.
