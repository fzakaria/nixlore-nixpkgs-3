From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Sun, 01 May 2016 21:21:30 +0000
Message-ID: <15095.c216073511@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216073511
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm

That can definitely work, however:
1. That doesn't compose well. For example, you can't have the grsecurity kernel module set that option while simultaneously setting that option yourself to apply additional patches -- you can only have one or the other.
2. That's a whole lot of work just to apply some patches, and it requires that you know about `linuxPackagesFor` and how it works (and the oddity of having to pass `self` yourself).

As an example, when we want to extend/override Haskell packages, we aren't required to re-implement `haskell` via `haskell = pkgs.callPackage <nixpkgs/pkgs/haskell-packages.nix> { /* ... overrides ... */ };`. Instead, we just provide an "overrides" function, thus keeping knowledge of the implementation out of our configurations. Presently, we can't extend the `linuxPackages` -- to add or modify a package in that set, we have to completely re-evaluate the expressions that make up the set.

I believe this PR makes things compose better and makes the kernel packages extensible without leaking knowledge of the implementation details into your configuration.
