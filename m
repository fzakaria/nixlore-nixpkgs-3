From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Mon, 19 Feb 2018 00:39:30 +0000
Message-ID: <32344.c366563666@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-366563666
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've got the start of a new version of quicklisp to nix.  Its not working, but it should be enough to understand the direction I want to take this in.

I generated an attr set that contains every software release in the current quicklisp dists.  The derivation it contains aren't very useful.  They basically just extract the source of each release and hand it off to buildLispPackage.  So, if you know the full set of releases you depend on, you can just depend on those directly.  I also generated an attr set that maps lisp system names to the release they come from.

Next, I wrote a small program that makes all the quicklisp releases available to ASDF and loads a system of your choosing.  It prints out a nix form describing the system it loaded.  This program plays a very similar role to quicklisp-to-nix-determine-dependencies, but it doesn't need to drive quicklisp at all -- all the source is already downloaded and ready to be compiled!  The derivations that it outputs depend on the appropriate releases.  Dependencies on things outside the lisp ecosystem need to be added in as overrides afterwards (like we already do).

The final step (as of yet unwritten) is to iterate across the existing list of systems and generate new-style lisp packages.  I haven't taken that final step because depending on the derivations I produce doesn't result in ASDF being able to locate the systems.  I'm having a hard time following how buildLispPackage manages to do that for the currently-existing ql-to-nix packages, so I'm not sure what is wrong with my new derivations.

@7c6f434c, would you mind looking at by branch over at https://github.com/bradleyjensen/nixpkgs/tree/quicklisp-closure ?
