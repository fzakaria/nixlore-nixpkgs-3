From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Tue, 26 May 2015 01:16:01 +0000
Message-ID: <7986.c105347382@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-105347382
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't oppose the idea, but this is too radical yet.

Yes, that's the point. I expect to get push-back from the contributors who don't like anything to change. :)

> It will conflict with every single change to emacs-packages.nix in master.

Yesterday I rebased it forward from the beginning of April. There were few conflicts.

> defaultOverrides part is ugly. I think we should strive for a design similar to python-packages.nix and python-packages-generated.nix or even haskellPackagesNg with it's per-compiler config (because it would be nice to support various Emacs versions and XEmacs).

I'm not sure what the exact complaint is here, but it sounds like you would prefer the list of extra packages be in a separate file, is that right?

> The following pattern is ugly and useless:
> 
>   ghc-mod =
>      let drv = { mkDerivation, ghc-mod, stdenv }:
>         mkDerivation rec { ... };
>      in callPackage drv { ... };
> 
> Why generate a function and then use callPackage when you can reference all the dependencies directly with self/super trick?

It's not useless; it is necessary to enable per-package overrides properly. In fact, this is exactly what haskell-ng does.

> Preferably, one should generalize melpaBuild with that awesome build-package-from-recipe thing. There's basically one word difference between the files, why copy-paste?

The former basically takes the recipe parameters on the command-line, while the latter passes in a path to the recipe file. They are quite similar, but not trivially so; in particular, the functions don't even take the same arguments.

> Why do you have that huge json with recipes and then melpaPackage does fetchurl for a recipe again? That is, what is the point of fetchurling recipes (which will generate files in nix store) when the size of a typical recipe is not much different from the size of its hash?

The JSON doesn't contain the recipe, just enough information to download the source. The recipes are not amenable to translating into JSON because they have an irregular structure. For actually building the packages, it's best to give the S-Exp directly to Emacs. But you're right, they are short enough it's probably best just to include the S-Exp in a string.

> Note that duplicates should actually be duplicates, version number difference may make a lot of difference.

It is very troubling to me that you would say this. The only purpose to generating package expressions automatically is so they can be regularly updated with minimal effort. If keeping the same versions is important now, it will always be important in the future; then, we should not upgrade packages frequently or automatically. If, on the other hand, upgrading versions is desirable in the future, there is no reason not to do it now.

NixOS PRs are never merged after an objection has been raised, so I will close this to clear the queue.
