From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Tue, 26 May 2015 02:30:58 +0000
Message-ID: <7986.c105363915@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-105363915
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It will conflict with every single change to emacs-packages.nix in master.
> 
> Yesterday I rebased it forward from the beginning of April. There were few conflicts.

A happy coincidence :)

The other problem with huge blobs is that if it happens to produce a problem then there's no way for people with write access to quickly fix it except to revert the whole blob.

> > defaultOverrides part is ugly. I think we should strive for a design similar to python-packages.nix and python-packages-generated.nix or even haskellPackagesNg with it's per-compiler config (because it would be nice to support various Emacs versions and XEmacs).
> 
> I'm not sure what the exact complaint is here, but it sounds like you would prefer the list of extra packages be in a separate file, is that right?

Yes and no. I would prefer `emacs-packages.nix` to be hand-written part that `import`s the generated part in a way very similar to `python-packages.nix`.

> > The following pattern is ugly and useless:
> 
> It's not useless; it is necessary to enable per-package overrides properly. In fact, this is exactly what haskell-ng does.

Hmm. I still think it kinda is, if one applies overrides before instantiating `callPackage`.

> >  Preferably, one should generalize melpaBuild with that awesome build-package-from-recipe thing. There's basically one word difference between the files, why copy-paste?
> 
> The former basically takes the recipe parameters on the command-line, while the latter passes in a path to the recipe file. They are quite similar, but not trivially so; in particular, the functions don't even take the same arguments.

Ah, okay.

> > Note that duplicates should actually be duplicates, version number difference may make a lot of difference.
> 
> It is very troubling to me that you would say this. The only purpose to generating package expressions automatically is so they can be regularly updated with minimal effort. If keeping the same versions is important now, it will always be important in the future; then, we should not upgrade packages frequently or automatically. If, on the other hand, upgrading versions is desirable in the future, there is no reason not to do it now.

The problem with elisp is that it's very easy to get a package that will appear work, except it actually wouldn't. E.g. I once managed to break `org-mode` in a nontrivial way by loading parts of it from a local repo and some other parts from `emacsPackages`. It would work, but it felt like if something otherworldly creeped into it in places.

With this I have a fear that an atomic move from the current stuff to generated MELPA (or even just a plain simple hand written `melpaBuild` in place of an ad-hoc builder) may break something in a nontrivial way.
Making that transition it in one big blobby go will likely to mean
- hurdles with bisecting problems,
- as a consequence => pains for users and blobby reverts.

I would be very unhappy if my new NixOS from master built pretty okay, but then in two days I would find out that `org-mode` or `proof-general` is creeping with ghosts. Especially on a laptop, especially in the middle of a work day.

Yet I'm not saying we should not do this. I'm saying we should check the new stuff to work first before dropping something someone is likely to actually use.
