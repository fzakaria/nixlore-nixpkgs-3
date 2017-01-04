From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Wed, 04 Jan 2017 16:24:58 +0000
Message-ID: <21243.c270414156@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-270414156
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment above overridePackages states that it should not be used in Nixpkgs, and I would recommend no less for overlays, as in both cases we are re-evaluating Nixpkgs fix-point.

I copied that note. I am not at all sure the extends idiom is expensive as the original fix-point is only "barely evaluated".

> This 60 MB consumption is a problem for another bug, which is that stdenv bootstrapping should not use allPackages function to create a new fix-point, but re-use the current one to extract the recipes of the packages that it needs for the bootstrap.

Ok this is a *much* larger conversation. I'm on the fence about whether this is a good idea for the existing bootstrapping, but it definitely isn't a replacement for cross which as far as I can tell requires multiple fixes. Let's talk about this in my cross and bootstrapping PRs.
