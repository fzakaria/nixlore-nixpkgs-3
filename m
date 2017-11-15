From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for new package: haskell-ide-engine
Date: Wed, 15 Nov 2017 22:17:16 +0000
Message-ID: <31697.c344747270@nixpkgs.nixlore.dev>
In-Reply-To: <31697@nixpkgs.nixlore.dev>
References: <31697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31697#issuecomment-344747270
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robinvd seems to have packaged `haskell-ide-engine` independently in https://github.com/robinvd/robinpkgs/tree/master/haskell-ide-engine. The last commit is only 24 days old and I have checked that it builds successfully against the NixOS unstable channel. That repo contains expressions referencing `<nixpkgs>`. It is not a `nixpkgs` fork or overlay.

Packaging it is not trivial because a number of packages / package versions is not on hackage, so we may need to consider all options to make installation easier:
 - Turn @robinvd's work into a proper overlay. I can help with that.
 - Remove vendored source code from that repo
 - Upstream everything his work into the `haskell-ide-engine` megarepo (if maintainers agree)
 - Integrate it into nixpkgs (which is what this issue is about)
 - Something else

It would be very nice to have `hie` in `nixpkgs` itself, so it can be discovered and used easily, so that should be the goal here.
@robinvd, how was your experience packaging `hie`? Do you think it would be a burden on nixpkgs?
