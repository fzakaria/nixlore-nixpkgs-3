From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 28 Mar 2016 07:21:02 +0000
Message-ID: <10851.c202277767@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202277767
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you know that packages are already built, without relying on the content of the nix-store?

By "secure fix-point package" [n.b. I accidentally left out the word package in the comment], I meant formally a function from "Any -> derivation" which is applied to each of the vanilla and secure package sets.

That said, that's not perfect and I am starting to see what you mean :).

> Note, the patching mechanism is a not used on derivation where none of the dependency changed.

Sure I guess I left out the base case in my algorithm, but that's what I meant. It just occurred to me this could work by overriding `mkDerivation` (or plain `derivation`) like cross compiling and it's multiple derivations.

> How would you check that if you intent to deploy this new configuration on another computer? Would you have to specify the remote, such that we can inspect its nix store?
> 
> But, one of the force of the Nix package manager is the fact that you can download pre-compiled binary packages by computing the hashes of the outPath.

I don't understand what your asking---I don't see how local vs remote is implicated in what I am proposing? Under my plan, binary substitution is completely transparent as it is today: when I say "check for build" I mean locally and from remote binary caches.
