From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Sat, 10 Feb 2018 14:11:26 +0000
Message-ID: <34798.c364657803@nixpkgs.nixlore.dev>
In-Reply-To: <34798@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#issuecomment-364657803
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In both cases you set `phases`, why? Should this be improved in `buildDict`?

s/you/the author/

I wondered myself, but now it seems that it is by design. `preBuild`
simply defines a bunch of functions, `buildPhase`s and `installPhases`s
are different for different derivations, other default phases would
either fail or are useless.

But its true I can just move it to `buildDict`. Done. Also made another
trivial change.
