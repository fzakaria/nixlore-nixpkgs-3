From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: `compose` and `pipe` functions
Date: Wed, 04 Apr 2018 13:15:22 +0000
Message-ID: <38422.c378595544@nixpkgs.nixlore.dev>
In-Reply-To: <38422@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422#issuecomment-378595544
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still super green to Nix, so apologies for any lack of knowledge when it comes to perf characteristics - is there a reason for that suggested slowness in the implementation of `pipe`? From what I can see in the docs / implementation `foldl'` should be strict on the operator so evaluation should be the same as if everything was inlined + the overhead of flipping. 

As for readability, I prefer pointfree (which these enable). The lack of an infix `(.)` operator for the straight compose function isn't ideal, but consider the following:
```nix
pipe [ a b c d ]
``` 
vs
```nix
x: d (c (b (a x)))
```
It comes down to stylistic preferences. Happy to keep it in my personal libs if it doesn't mesh with the style used through the rest of the repo.
