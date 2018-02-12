From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Mon, 12 Feb 2018 00:44:50 +0000
Message-ID: <33898.c364806763@nixpkgs.nixlore.dev>
In-Reply-To: <33898@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#issuecomment-364806763
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, after many more experiments it doesn't get much better (-0.15s) than what `os/doc/efficient-comparisons` already had even with some advanced memoization hackery and hand-made common subexpression elimination. Random jitter thwarts all my efforts.

I can make it evaluate in 2.7s instead of 3.1s (which is statistically significant) with some minor loss of ordering (because `builins.sort` seems to be implemented in an unlucky for my hackery way), but I really prefer not to, because that unordering will get worse as more modules get added to nixos.

Lets merge `os/doc/efficient-comparisons` and then see if you still want an option to disable sorting.
Pushing sorting to docbook generation is very untrivial.
