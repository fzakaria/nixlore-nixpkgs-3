From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Thu, 22 Feb 2018 17:05:20 +0000
Message-ID: <32344.c367749642@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-367749642
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries.  Take your time.  I'm unblocked, now.

An important thing to note is that my branch doesn't (yet?) generate derivations for pre-compiled lisp code.  The simple-date dependency cycle has me convinced that our current solution for pre-compilation is prone to breakage.  We can't require that every system in a given asd be compiled.  The simple-date dependency cycle is a good example why we can't.

Here are the options I considered.

- Generate one nix derivation for each lisp system contained within the asd files.  Unfortunately, during system lookup, ASDF stops when it finds the first asd file that could contain the desired system.  So, having multiple packages provide asd files with the same name isn't an option.  We can change how ASDF searches (they have a list of system-locator functions that you can add to), but I'm hesitant to go down that road.  Seems like we're likely to run into other problems.
- Use ASDF's ability to compile a system into a single fasl (compile-bundle-op).  I'm not sure how to get ASDF to automagically use those bundled fasls or whether they are well behaved.  For example, suppose we have bundles for systems A and B.  Let's say B depends on A.  If we load B, do we automatically get the effect of loading A?  Will loading A cause redefinition warnings?  I need to investigate this more.  If we can't get ASDF to transparently load our pre-compiled system, I'm imagining we might have a nix function like sbclWithPackages that takes in a set of lispPackages.  When you run SBCL, it would load the pre-compiled systems before passing control over to you.  If you choose not to use sbclWithPackages and instead depend directly on SBCL and the lispPackages, you just won't benefit from pre-compilation.

I'm thinking the second one is much less likely to have unanticipated difficulties.
