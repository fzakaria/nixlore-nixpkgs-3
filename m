From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 06:22:10 +0000
Message-ID: <45717.c418254038@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418254038
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exact system checking is never good a good idea, whether on stdenv.hostPlatform.system or stdenv.system. It breaks down with CPU variants (did you really mean armv6 and not armv5?),

But you do need to check for the specific architecture from time to time. For instance ARMv6 and below on GCC need to link `-latomic` under certain circumstances (only when using `std::atomic<uint64_t>` or something like that). And for downloading prebuild binaries (+ optionally patchelf'ing them to Nix libraries) is a relatively common operation where `stdenv.system` is the exact right thing to use.

> It's cool to know the 95% lower bound, BTW. This is a good thing to point to to say that most things ought to cross compile :). Thank you for that.

I don't see how that's related at all... having the conditions be for the correct platform is a necessary but not sufficient condition. Most of the problems will come from something else than packages having some build platform specific conditionals.

> Simply put, they may not even aware they wrote something sub-par.

For many of the cases, people cannot have possibly written `stdenv.hostPlatform.system == foo` over `stdenv.system == foo` because `stdenv.hostPlatform` has existed for like <2 years while `stdenv.system` has been there for >10 years.
