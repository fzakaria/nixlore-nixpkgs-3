From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildStackProject in nix-build
Date: Thu, 05 Oct 2017 17:13:17 +0000
Message-ID: <30072.c334531407@nixpkgs.nixlore.dev>
In-Reply-To: <30072@nixpkgs.nixlore.dev>
References: <30072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30072#issuecomment-334531407
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's selling Stack a little short. Certainly it's intention is to be a production tool, not just a dev tool. It is quite often used to build production deployments with it. The whole selling point is that it makes build reproducible. The only significant source of actual nondeterminism that I can think of is the ability to specify a branch for a git-based `extra-dep` instead of a revision. But that's generally considered bad practice.

I understand that there are significantly more points of failure (in terms of reproducibility) with anything as heavily networked as Stack, but I do believe that nondeterministic builds are the outlier with it. I don't consider it worse than the other common forms of nondeterminism in Nix, like `builtins.fetchTarball`.

Granted, I'm a bit biased, as I don't even use Stack this way exactly. I do nutty stuff like this:

```nix
{ }:

let
  nixpkgs = import ./nixpkgs {};
in nixpkgs.haskell.lib.buildStackProject {
  ghc = nixpkgs.haskellPackages.ghcWithPackages ...; # Not the GHC given by stack!
  ...
}
```

The nice thing about this is that I set the resolver to `ghcXXX`, which is a resolver with zero packages included, and Stack will just use the packages selected by my Nix expression since they're effectively baked into the GHC. This makes the `nix-build` more like a normal Haskell derivation, and I get the nice developer experience with the Stack CLI.
