From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Thu, 13 Jul 2017 20:17:44 +0000
Message-ID: <17126.c315190218@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-315190218
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this message I discuss the causes of this problem and some possible solutions.

## Causes

There are a few causes of this problem. 

* The Nix manual is sub-optimal: 
There are at least 80 occurrences of the word "available" in the Nix manual, but there is no good definition of what "available" means. Additionally, the word available is interpreted by the author to mean something very specific; a logical relationship involving unfree. This meaning will never be the one a first time reader will be able to comprehend, especially considering that the word unfree is not even listed in the Nix manual.

The Nixpkgs manual does contain this information, but that makes it appear as if Nix and Nixpkgs are written by two independent entities, which have never even heard of each other, but in fact the manual is written largely by the same person. 

The various manuals need to be heavily cross-linked and intra-linked to make them more useful. In at least 20 places I would expect the word "available" to be hyperlinked.

* A minority wants to impose their political agenda onto others by making it more difficult to install proprietary software and claim that a system which by default is not fully operational is better.

## Solutions

* A solution that probably everyone could live with would be modifying the installer to generate a configuration.nix file containing by default all the code for controlling free/non-free code as in the manual in a commented block with additionally a big warning explaining the user what it means, especially in relation to the behaviour of `nix-env -qaP`. There are ways to enforce that the user has actually read this information, if this wouldn't already solve the problem. For systems other than NixOS, this could be output on stdout.

* Another solution which would cover 99% of the cases is to identify popular packages and import those string constants into nix-env -qaP and inform the user that enabling unfree is required via the well-known snippet. This would cost 5KB in the binary size, while saving a latency of seconds (and possibly an expensive search of minutes to hours with the worst case being deciding that NixOS is not worth the trouble).

* Yet another solution is to print to stderr a warning that nix-env -qaP output is incomplete when unfree software is disabled while introducing another option to disable such warnings.

* Finally, nix-env -qaP could also just search on nixpkgs as a fallback code path and tell the user the exact same response as was given via IRC. The latency of this would be slightly higher, but considering that reading a manual and finding the right section for a user will take at least 1 minute, I expect that a computer is faster in operation in most cases. Additionally, nix-env could output to the user that the quick path failed, and that it will now go to a slower mode in order to help the user as a service to the user.

I recommend to implement all solutions until the number of questions on IRC about this topic goes to zero.
