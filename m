From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Sat, 03 Mar 2018 08:30:24 +0000
Message-ID: <32344.c370130482@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-370130482
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The lisp ecosystem is very hostile to nix. 

Well, parts of it are.

>Too many packages have side effects (especially filesystem side effects) in their asd files.  Just loading the asd (which ASDF needs to do in order to answer any questions at all about the system) can have side effects.

I think that shouldn't require anything else to be installed, though?

Then it is just a postUnpack action.

>Some systems produce source files that other systems in the same asd depend on.  In either case, we have a problem because I wanted to treat release source as read-only.

Hm. I wonder if the two our favourite problems ever go together. Namely, do circular release-level dependencies ever combine with non-trivial ASDF system behaviour. Although, maybe such systems can just be blacklisted.

>This isn't compatible with pure or hydra-like build environments (since quicklisp will be hitting the network), but the results are conceptually pure. 

Hm. Is there any benefit over just running Quicklisp in nix-shell?

On the other hand, if we have a list of fetch expressions for Quicklisp releases, and a correspondence from systems to releases needed, we don't even need Quicklisp in build-time: just unpack the needed releases.

>To handle pure build environments, we could create our own quicklisp dist backed by the nix store.

Well, I think having the current solution at least for nicely behaved systems would be better than not having it; but how would a separate Quicklisp dist help? I mean, the problems with ASDF systems are the problems with upstream sources, if you want to patch or blacklist, we can just do it while doing things based on the Quicklisp package versions?
