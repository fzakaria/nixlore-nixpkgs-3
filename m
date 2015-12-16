From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 18:26:51 +0000
Message-ID: <11750.c165203800@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165203800
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thomas Tuegel notifications@github.com writes:

> > How does one to override `emacs` with this?
> 
> `emacsPackagesNg.override { emacs = ...; }`

Well, yes, but then, fix me if I'm wrong here, suppose I want a package
from unstable MELPA in my `emacsWithPackages`. I'll need to override
`emacsWithPackages`, `emacsPackagesNg`, and `melpaPackages` together to
get my

  emacsWithPackages (with emacsPackagesNg; with melpaPackages; [
    ...
    the_package
    ...
  ])

Won't I? (like in #10811) This is not going to be pretty. Where as with
my code above overriding one `emacsPackageSets` thing would do.

(It's also just struck me that one can put `emacsWithPackages` into
`emacsPackageSetsGen` thing, so that one could have other permutations
of package versions by supplying a single function that generates a
scope of packages from { nix, elpa, melpa, melpa-stable } attrset).

> > You override package sets with each other, but wouldn't it make sense to allow the access to all the sets?
> 
> I'm not sure about this; Emacs won't allow multiple versions of a package in the same environment, i.e. we need to have a single, coherent set of dependencies for all Emacs packages (per Emacs version, anyway).

1) `emacsPackagesNgGen` idea in my code above addresses this, I think.
2) You can't guarantee that the user won't add one manually into the
   environment there anyway, so it should be user's responsibility.

> > I mean, it seems to me that we should move `elpaPackages`, `melpaStablePackages` and `melpaPackages` into a kind of `emacsPackagesNgGen` so that they get their `emacs` from it
> 
> This statement confuses me; the reason I merged all the sets into one was so they would have a single, coherent set of dependencies, including `emacs`.

I mean, like in `emacsPackageSetsGen` in my code above.

In one sentence my concern is this: I don't like that `elpaPackages`,
`melpaPackages`, and `melpaStablePackages` are top-level attributes, as
you'll have to override all of them together which means that having two
different `emacsWithPackages` with one nixpkgs config would be painful
(and in the previous message and in this message above I proposed a
simple way to fix this).
