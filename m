From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Fri, 09 Oct 2015 14:55:09 +0000
Message-ID: <10215.c146894985@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146894985
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

> We'll need a variant of that package set that uses ghc instead.

Understood. This is essentially what @k0001 was suggesting with the `ghc7102_for_ghcjsHEAD` idea, I think. However, you raised an understandable concern at that time, though:

> I'm not particularly fond of the idea of defining lots of "duplicated" package sets. It would be great if we'd find an elegant way to avoid that.

That's where my previous comment comes in. Although admittedly a long read, it was an attempt to propose a (hopefully) elegant solution - something that I think is starting to become increasingly important with GHCJS complicating the Nix/Haskell ecosystem.

> For testing purposes, you can simply define such a package set by overriding the `ghc` argument to `haskell.packages.ghcjs`.

Just as a minor clarification - one would also have to override the packages that have GHCJS-specific build information (eg. `ghcjs-dom`, `reflex`, etc.)
