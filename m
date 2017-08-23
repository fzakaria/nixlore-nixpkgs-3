From: "gdonval" <gdonval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Wed, 23 Aug 2017 19:39:31 +0000
Message-ID: <28464.c324440876@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324440876
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, that's fine by me ! :) We could just put a sentence in the documentation afterwards to let people know about this...

If I suggested such an impure thing to begin with is because I was under the impression that `packageOverrides` wouldn't work. Actually, I thought at first that this bug was caused by an interaction with the older `gcc` version used by default by `stdenv`. So I tried to override the default `gcc5` with `gcc7` using `packageOverrides`. I couldn't make it work: I understand more the step-by-step bootstrap process of `stdenv` now so I see why I was hitting a recursion infinite loop...

I also tried to use `libsigsegv-2.5` instead of `libsigsegv-2.11` to no avail, certainly because again that version is hardcoded in the bootstrap process.

So in our case, would a conditional application of the patch dependent on a new `fixOlderKernel ? false` flag be enough?
