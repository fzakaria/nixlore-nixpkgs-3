From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Thu, 16 Apr 2020 17:50:08 +0000
Message-ID: <85103.c614800782@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614800782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining this @FRidh. What I'm getting out of this, is that in order to improve `wrapGeneric`'s safety regarding API/ABI compatibilities, we should teach it to identify packages which can (or perhaps _cannot_) be grouped together. 

As of now, the variable `envPkgs`, holds a list of all inputs found in the dependency graph which propagate an environment variable. It should be possible with this list at hand, to write a safety check that will `abort` if it finds derivations in all of those `envPkgs` with the same environment variables propagated, but with incompatible APIs/ABIs.

I can write this safety check, but I'll need help to gather all the information regarding such existing incompatiblities. Besides different Python versions, (not only 2 vs 3 I suppose but also 3.3 vs 3.6 vs 3.7...), I'm not aware of any more such incompatiblities.
