From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 22:19:32 +0000
Message-ID: <35543.c368671396@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368671396
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm talking about working toward the future now. I think the system you've built so far has validated itself beyond imagination, you've literally revolutionized cross-compilation IMO. Now let's make a transition path and clean up.

Thanks :). May the revolution continue then! The plan I originally had was change GCC, GHC, and other libraries so

1. Shorter term: we never build run time libraries and the compiler itself in the same derivation
2. Longer term: All targets are simultaneously supported.
3. Drop `targetPlatform`.
4. Use whatever terminology we want as we actually aren't dealing with the autoconf concepts anymore.
