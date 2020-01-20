From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Mon, 20 Jan 2020 21:41:28 +0000
Message-ID: <77985.c576438383@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576438383
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if I misunderstand your point, but both are LTS distros that exist for a while, right? This change affects nixos-unstable and the upcomming release.

Actually, I am too not sure what you are saying here. Do you mean that if I want to use older gcc, I should be not using Nix/Nixpkgs? That defeats the purpose of my objection :)

> > It also is a bit suspicious to me that you say that 4.8 is working, but not 4.9 or 5.0, which makes me think that nothing is fundamentally wrong with modern glibc support in any of these compilers.
> 
> Both GCC-versions used headers that were deprecated and removed from glibc and upstream didn't publish a version which fixes that. From my own perspective, the other option (well, apart from starting to have multiple glibc versions, but I'm really not sure which side-effects this will cause) would be to patch GCC accordingly and I'm not sure if we want to take that burden.

I agree, the approach with multiple versions of glibc is not likely to work well. I'm not sure why do you call this a burden, the patch would need to be applied only once.

> Please note that we don't have a `gcc48Stdenv` defined atm, so this compiler is hardly used.

I was using gcc48 for over a year now, and, honestly, didn't even know this was the case. An `stdenv = overrideCC stdenv gcc48` override was doing it for me.

> Ah, no worries :) IMHO it's perfectly fine to raise concerns by such a change, no matter if they contribute to this change or not!

Cheers!

> Hmm, I see. What should happen with the affected packages I either fixed or dropped?

It seems like you already did all the work of fixing the affected packages to work without gcc48, so, I guess, those fixes should be used.
