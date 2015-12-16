From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 22:24:02 +0000
Message-ID: <11750.c165272979@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165272979
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All you need to do to override a package is:
> ...

So, am I right to assume that after all those changes (including the
ones cited below)

  let
    em = emacsPackagesNg.override (self: {
      emacs = self.emacs.override { withX = false; }
      foo = self.melpaPackages.foo;
    });
  in em.emacsWithPackages (p: with p; [ foo ]);

will generate a derivation with a single `emacs` with `withX` option set
to `false` and `foo` package from unstable MELPA compiled with that
`emacs`?

> No, the filesystem guarantees the user can't do that: the files will collide and they'll only get one version. It may not be the version that they want, but that's what they'll get. It should be on us to ensure (at least) that a pure `emacsWithPackages` environment is completely consistent.

I agree on the latter point, but the former still holds, because at
least `melpaBuild` generates paths like
`share/emacs/site-lisp/elpa/anzu-0.52` which would not collide for
different versions.

> I think there is some confusion about what the top-level `melpaPackages` is. It's not something that you _can_ override. It's just a function that inserts the MELPA packages into another package set. The consistency of dependencies is ensured by the fix-point trick.

Ah, okay.

> What I'm getting from this is:
> 1. It's confusing that `elpaPackages` etc. are top-level attributes, since the user should never refer to them, and

Yes!

> 1. Along with the previously proposed changes to `emacsWithPackages` (i.e. making it "know" its own package set), I should move it into `emacsPackagesNg`.

Yes.

> Should I remove `elpaPackages` etc. or rename them to `elpaPackagesFun`?

Unless there's an argument against it, I would prefer them to be
completely hidden into `emacsPackagesNg` so as not to confuse users (and
hydra). AFAICS, the majority of top-level `*Gen` and `*Fun` things in
`all-packages.nix` are to be used by users.
