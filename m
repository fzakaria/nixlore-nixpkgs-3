From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 18:48:39 +0000
Message-ID: <27083.c327267991@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327267991
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand what is wanted here, because several people have chimed in with what seem to be disparate goals. So, I'm going to address the original poster and explain what is going on and how we might solve it.

The original problem is that the following installs the stable version of `counsel` as a dependency of `counsel-projectile`:
```.nix
emacsWithPackages (epkgs: (with epkgs.melpaPackages; [ counsel-projectile ]))
```
while this gives the latest unstable version of `counsel`:
```.nix
emacsWithPackages (epkgs: (with epkgs.melpaPackages; [ counsel ]))
```
Why does this happen? `epkgs` is a single package set with consistent dependencies where stable versions are preferred where they exist. `epkgs.melpaPackages` is the set of unstable packages with dependencies resolved in `epkgs`. Others in this thread have alluded to the fact that this is fundamentally inconsistent, and that is true.

If we want to use the unstable version of some packages, we should override the set consistently,
```.nix
let
  emacsPackages = (emacsPackagesNgGen emacs).overrideScope (super: self: {
    counsel = self.melpaPackages.counsel;
    counsel-projectile = self.melpaPackages.counsel;
  });
in
  emacsPackages.emacsWithPackages (epkgs: with epkgs; [ counsel-projectile counsel ])
```
This ensures that the packages seen by Emacs are a single consistent set.

This is not very ergonomic and we should discuss how to improve that. For example, we could remove the `melpaPackages` etc. sets because they should not be used. (Exception: if you are overriding a package that isn't a dependency.)

> That said, I think that if we switch to "package from the same set first" approach and make `emacsWithPackages` fail when it has two versions of the same package, we might end up with a better overall usability (users will need to do less overrides) than now.

The fix-point construction I described above guarantees a consistent package set, so I don't understand what this would be good for.
