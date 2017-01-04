From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Wed, 04 Jan 2017 11:04:18 +0000
Message-ID: <21243.c270346739@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-270346739
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 
> Note in 2278414#diff-19c9515018ff76dea736b57000a62d5bR49 I use overridePackages in a way that I worry would be hard to replicate with this.

Let me disagree, this can easily be replicated by exposing under nixpkgs the set of overlays which are being used, such that you can extend it in the next Nixpkgs import.

The comment above `overridePackages` states that it should not be used in Nixpkgs, and I would recommend no less for overlays, as in both cases we are re-evaluating Nixpkgs fix-point.  To this point I would also agree that we already do that in a different way for stdenv and consumes 60 MB in all Nixpkgs evaluation.  Changing from one way of consuming 60 MB to another way is point-less.

This 60 MB consumption is a problem for another bug, which is that stdenv bootstrapping should not use `allPackages` function to create a new fix-point, but re-use the current one to extract the recipes of the packages that it needs for the bootstrap.
