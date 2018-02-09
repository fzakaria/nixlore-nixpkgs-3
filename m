From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Fri, 09 Feb 2018 03:32:05 +0000
Message-ID: <32344.c364325257@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-364325257
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need a completely re-thought quicklisp-to-nix workflow.  This approach is too complex.  I'm investigating workarounds for cases where hacks aren't working.  I've become increasingly convinced that lispPackages is a futile venture.  We'll always be dealing with edge cases that don't quite work right.

Imagine a nix function quicklispClosureForSystems.  It takes in a list of strings (Common Lisp package names that quicklisp is aware of -- that is, things you can quickload).  This function returns a derivation which quickloads those packages and then captures the result.  Maybe we capture the whole quicklisp directory, maybe we only capture the actual software releases it fetched (and the generated fasls?).  Either way, this derivation produces a directory containing all the systems you requested and all of their dependencies.  You could then add that directory to your ASDF search path and you would be able to load all the systems you need.
