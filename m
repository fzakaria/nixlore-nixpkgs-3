From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Fri, 17 May 2019 11:47:18 +0000
Message-ID: <61593.c493424981@nixpkgs.nixlore.dev>
In-Reply-To: <61593@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#issuecomment-493424981
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I changed the base to `haskell-updates` and removed everything from the `broken` section in `configuration-hackage2nix.yaml` that depends on `hakyll`. But I didn't do any builds, because that would be too time/bandwidth/storage consuming for me right now.

I find this workflow to be quite a frustrating one and I would like to explain here how I come to that conclusion.

First of all this is a commit that doesn't change anything to the better for me. If I build `hakyll`, I still get an error that the package is broken. I can't tell OfBorg to build it, and I can't easily prove to anybody else, that the packages builds now. For me I still need to remove the `broken` attribute with `overrideCabal` until the package set is regenerated.

Second, this leaves me with reverse dependency resolution, a task that I've never needed to do in other sections of Nixpkgs. Why should I care wether `agda-snippets-hakyll` builds? I fixed `hakyll` and every other problem with `agda-snippets-hakyll` should be subject to somebody trying to fix that package. Still in the current situation I need to remove `agda-snippets-hakyll` from `configuration-hackage2nix.yaml` because otherwise it could stay marked as broken while it actually could build.

Regarding this new practice of marking packages automatically as broken I agree with the reasoning @peti laid out [here](https://github.com/NixOS/nixpkgs/issues/59409#issuecomment-483187716):

> The change prevents people from wasting half an hour of their lives trying to compile a package that we already know will not succeed.

So I wonder wether it would be possible to only mark packages as broken if theyself fail to build? Packages with a broken dependency will fail to evaluate anyway, even if they are not marked as broken. This way I wouldn't need to work my way through the package set and find reverse dependencies.

Atm this blew up the time I take to simply remove a patch from ~30min to 3h. I'm already more of a low volume contributer but if this stays this way I'll find even less time to upstream my patches…

Still: Thanks for all the work.
