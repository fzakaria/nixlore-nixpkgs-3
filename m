From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Fri, 09 Feb 2018 08:23:05 +0000
Message-ID: <32344.c364366531@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-364366531
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what you are saying is that we need an attribute set with all the 
quicklisp sources, an attribute set that gives the transitive dependency
source list for each quicklisp quickloadable name, and an attribute set
that gives native dependencies for the most popular quicloadable names?

Then it would be feasible to mix with non-Quicklisp things, and even —
at my own risk w.r.t. precompiling correct things — to have a more
stable part of my profile precompiled while mixing it with the
fast-changing one and rebuilding a sane amount.

Maybe ASDF could be convinced to look for FASLs in multiple places, too.
