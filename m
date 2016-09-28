From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Wed, 28 Sep 2016 15:19:04 +0000
Message-ID: <18934.c250199240@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-250199240
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel

> - [ ] Fully automate package updates.

:+1:

> - [ ] Finish replacing `emacsPackages` with `emacsPackagesNg`. 

:+1:

> The former has no automatically-updated packages and is generally
> out-of-date. `emacsPackages` also has relatively few packages. As
> @mdorman put it, they are an attractive nuisance. We have avoided
> making this change before because it could break configurations, but
> there is a new stable release due in a few days, so this is the best
> time to introduce breaking changes into master. @oxij I think this is
> the rejected PR you referred to; is it in any condition to be
> re-opened?

Yep, I have some of that there, but I'm not sure that it's realistically
possible to push that to 16.09. I did rewrite most of emacsPackages into
emacsPackagesNg (or thrown them away because MELPA has them already),
but I didn't test most of them to actually work.

What we could totally do, though, is to officially deprecate
emacsPackages in 16.09 and then chop at them piece by piece via:

```
emacsPackages = {

  ...

  package = emacsPackagesNg.package;

  ...

}


emacsPackagesNg = {

  package = actual-package-expression;

}
```

> - [ ] Remove generated packages that do not have reproducible builds. 

Agreed.

> - [ ] Fix (prohibit) dependency overriding.

Agreed.
