From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Fri, 04 Sep 2015 23:01:34 +0000
Message-ID: <8819.c137875136@nixpkgs.nixlore.dev>
In-Reply-To: <8819@nixpkgs.nixlore.dev>
References: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819#issuecomment-137875136
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Short answer: no.

I've just updated node.nix and the packages to the latest version of Popcorntime (0.3.8-3). However, I still got trouble with npm. I've been tearing my hear out a number of times on this and similar issues.

In this case, versions of some sub-sub-dependency are ill-defined. For instance `optjs` has version `3.2.1-boom` (https://github.com/dcodeIO/opt.js/blob/master/package.json#L4), which isn't a valid semver version. I'm not sure whether this actually is the problem, but it seems closest.

That's all for a source-based package. I also tried 0.3.8-3 as a binary package and comes very close to working, so we might not need all the hair-tearing mentioned above.
With the binary-based package (found here: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-bin-0.3.8-3), the interface starts, but videos do not play yet. This probably has to do with libffmpegsumo.so being incompatible, but I'll give it another go tomorrow.
