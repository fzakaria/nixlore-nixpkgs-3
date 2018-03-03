From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Sat, 03 Mar 2018 03:26:07 +0000
Message-ID: <32344.c370113141@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-370113141
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah!  The lisp ecosystem is very hostile to nix.  We can't even pretend that quicklisp releases are anything like a package from another package manager.  Too many packages have side effects (especially filesystem side effects) in their asd files.  Just loading the asd (which ASDF needs to do in order to answer any questions at all about the system) can have side effects.  Some systems produce source files that other systems in the same asd depend on.  In either case, we have a problem because I wanted to treat release source as read-only.

Every time I try to impose nix-like strictness on the lisp ecosystem, I run into problems because packages make use of the flexibility I'm trying to take away from them.  The most annoying part is that I don't necessarily think the packages are doing anything wrong (given the ecosystem they live in).  Sometimes there just isn't a better option.

I'm going to shelve my branch that tries to revolutionize quicklisp-to-nix.  I'm going to pursue a different avenue.  I want to stop going against the grain.  This means giving up on some of the niceties that nix provides, but I don't feel like battling the lisp ecosystem whenever something changes.

Here's the rough idea.  I'll create a nix function that takes a list of lisp system names.  It produces a derivation which produces a quicklisp installation where those systems have been quickloaded.  This isn't compatible with pure or hydra-like build environments (since quicklisp will be hitting the network), but the results are conceptually pure.  The distinfo is fixed, and quicklisp does its own hash checking.

To handle pure build environments, we could create our own quicklisp dist backed by the nix store.  Looking around the quicklisp source, I think this is doable.  No obvious blockers jumped out at me, but it will be slightly hacky.  Maybe I'll send a pr to quicklisp to clean up the slightly gross things we would have to do.
