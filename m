From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix unusable from within a nix-shell
Date: Thu, 18 May 2017 12:31:56 +0000
Message-ID: <25717.c302390011@nixpkgs.nixlore.dev>
In-Reply-To: <25717@nixpkgs.nixlore.dev>
References: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717#issuecomment-302390011
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I should have outlined my use-case as motivation.

Currently we have a Haskell project that developers use stack on. However as we all know, as far as nix is concerned, stack-things are just blobs. Notably if you want to enable developers to use stack but want to use nix for some things (deploys, CI, builds), you have to meet half way somehow.

I met half way like this. Start with an LTS package set matching LTS package set used in project. This is easy enough, nixpkgs does this already. Stack has a feature where you can however stray from this LTS package set and specify packages with specific versions from Hackage. Question is how to accommodate for this without developers having to change nix expressions. My nix solution is as follows.

* `runCommand` a Haskell program that parses stack.yaml, extracts these versions and spits out expressions that are themselves `runCommand`
* in these `runCommand`s call cabal2nix on those packages and make $out the generated expression. Indeed I set `NIX_REMOTE = "daemon";` in the `env` of this runCommand as necessary.
* in my package set my overrides just become `haskellPackages.callPackage run-command-output-expression`

However this is not enough. Even if NIX_REMOTE=daemon, nix-daemon might not be running. In my experience with developers so far, it's not.

There are couple of ways forward here:
* document NIX_REMOTE and nix-daemon requirement: I think this is quite bad because cabal2nix just won't work in some use cases without it
* modify cabal2nix such that it doesn't use nix-prefetch-url (if given some flag): we lose cache of the few MBs the Haskell package might be but everything works regardless of env
* modify nix-prefetch-* so that it does not copy to the store if given some flag and allow cabal2nix make use of that functionality

My favourite is the second option but I understand your reasoning for not wanting to do that too. Last option would be nice but depending on implementation, the most work.

I hope you can at least see why this is a problem: `nix-build` suddenly becomes "hey why doesn't it work, I didn't read the doc, make it work" or some ugly wrapper scripts (with same issue).

In the end it's your call.
