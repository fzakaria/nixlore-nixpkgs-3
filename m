From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Wed, 10 Oct 2018 23:55:46 +0000
Message-ID: <11503.c428771315@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-428771315
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a problem in the sense that I, as a user, would expect `emacsPackagesNg.melpaStablePackages` to be a mostly-closed (maybe some dependency on GNU ELPA) set of packages based around MELPA Stable.

MELPA Stable is not closed itself: Stable packages can depend on un-Stable packages. So, it is not possible for us to provide a closed package set because unfortunately none exists.

> Perhaps we're talking past each other, since at least _some_ direct dependency seems necessary to produce a working `emacs` install with packages at all and it's honestly not that hard to create one:

Yes, I thought you had something else in mind. To follow from your example, this would produce two versions on `load-path`:

```.nix
emacsWithPackages (epkgs:
  [
    epkgs.melpaStablePackages.ivy
    epkgs.melpaPackages.ivy
  ]
```

We should detect that multiple packages with the same `ename` are on `load-path`, and fail the build in this case. We can reduce the likelihood of this happening by removing the nested package sets, i.e. not have `epkgs.melpaStablePackages.ivy` and `epkgs.melpaPackages.ivy`, but only `epkgs.ivy`.
