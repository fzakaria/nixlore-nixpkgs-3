From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 22:46:50 +0000
Message-ID: <18934.c249719840@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249719840
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because there is considerable interest in the ability to rollback configurations with Nix, and because Emacs doesn't offer this feature natively, I will not delete the generated packages at this time. To keep them, I think their quality must improve; therefore, I suggest the following:
- [ ] Fully automate package updates.

Right now, it takes three commands to update a package set, but this could be automated down to one command for all the package sets. @mdorman If I get this part working, are you still willing to take over periodic updates?
- [ ] Finish replacing `emacsPackages` with `emacsPackagesNg`. 

The former has no automatically-updated packages and is generally out-of-date. `emacsPackages` also has relatively few packages. As @mdorman put it, they are an attractive nuisance. We have avoided making this change before because it could break configurations, but there is a new stable release due in a few days, so this is the best time to introduce breaking changes into master. @oxij I think this is the rejected PR you referred to; is it in any condition to be re-opened?
- [ ] Remove generated packages that do not have reproducible builds. 

If we continue to carry the generated packages, I think we should at least keep the promise that building your configuration on different machines will actually _work_. Right now, it mostly works, which is the worst possible state. (If it didn't work at all, at least it wouldn't be surprising.) This means removing the generated packages that are fetched from EmacsWiki or CVS repositories. These fetch methods are actually deprecated upstream, so I don't think this is a radical step.
- [ ] Fix (prohibit) dependency overriding.

This issue has appeared several times, although I didn't mention it here. You can't have multiple versions of the same package in your Emacs environment! To take a recent example, if one package depends on `avy-0.4.0` then _every_ Emacs package that depends on `avy` must use that version. The generated Nix expressions will happily let you override the dependencies of just one package, with unpredictable results. While we can never stop a determined user from shooting themselves in the foot, we could at least not hand them the gun.
