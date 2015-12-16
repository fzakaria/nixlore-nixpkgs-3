From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 18:42:08 +0000
Message-ID: <11750.c165207332@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165207332
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, yes, but then, fix me if I'm wrong here, suppose I want a package from unstable MELPA in my `emacsWithPackages`. I'll need to override `emacsWithPackages`, `emacsPackagesNg`, and `melpaPackages` together

Like you suggested, it would be convenient to have `emacsWithPackages` be in the set `emacsPackageNg`, so let's assume I've already done that.

All you need to do to override a package is:

```
emacsPackagesNg.override (self: {
  # Suppose the stable version of foo from ELPA is used by default
  foo = self.melpaPackages.foo;
  # By default, the "most stable" version of a package is chosen, 
  # but the original packages remain in `self.elpaPackages`, 
  # `self.melpaStablePackages`, and `self.melpaPackages`.
})
```

This would override that package everywhere that it's used as a dependency (so if `emacsWithPackages` is included in the set, that's overridden, too).

I think there is some confusion about what the top-level `melpaPackages` is. It's not something that you _can_ override. It's just a function that inserts the MELPA packages into another package set. The consistency of dependencies is ensured by the fix-point trick.

> You can't guarantee that the user won't add one manually into the environment there anyway, so it should be user's responsibility.

No, the filesystem guarantees the user can't do that: the files will collide and they'll only get one version. It may not be the version that they want, but that's what they'll get. It should be on us to ensure (at least) that a pure `emacsWithPackages` environment is completely consistent.

> In one sentence my concern is this: I don't like that `elpaPackages`, `melpaPackages`, and `melpaStablePackages` are top-level attributes, as you'll have to override all of them together which means that having two different `emacsWithPackages` with one nixpkgs config would be painful (and in the previous message and in this message above I proposed a simple way to fix this).

What I'm getting from this is:
1. It's confusing that `elpaPackages` etc. are top-level attributes, since the user should never refer to them, and
2. Along with the previously proposed changes to `emacsWithPackages` (i.e. making it "know" its own package set), I should move it into `emacsPackagesNg`.

Should I remove `elpaPackages` etc. or rename them to `elpaPackagesFun`?
