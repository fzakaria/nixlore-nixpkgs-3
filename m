From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Use jailbreak to deal with over-specified version restrictions in Cabal builds
Date: Sat, 08 Sep 2012 14:47:38 +0000
Message-ID: <124.c8388235@nixpkgs.nixlore.dev>
In-Reply-To: <124@nixpkgs.nixlore.dev>
References: <124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124#issuecomment-8388235
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages require a specific version for a valid reason, but in that case we're directly providing the right derivations directly in nixpkgs. So from a user perspective I guess it doesn't matter.

Well, I'm not exactly sure if it will matter from a maintainer's perspective. I've had to explicitly specify a lower dependency for a package myself some time ago because I wanted to avoid an upstream bug, which wasn't fixed by the time. So by removing the dependency, the package will build just fine in nixpkgs but is using the "bugged" version of the dependency.

But as this was just a personal experience I had, I'm not sure how often this occurs in general.
