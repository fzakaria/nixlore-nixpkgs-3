From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 22:49:18 +0000
Message-ID: <11750.c165278109@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165278109
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your example is not quite right, it should be

```
let em = emacsPackagesNg.override (super: self: { 
      emacs = super.emacs.override { withX = false; };
      foo = self.melpaPackages.foo;
    });
in em.emacsWithPackages (p: with p; [ foo ])
```

The main difference is that the argument to `override` takes two arguments: `super` is the package set _before_ overriding and `self` is the package set _after_ the overrides are applied. The `emacs` attribute comes from `super.emacs.override` because `self.emacs.override` would recurse infinitely. This expression would do exactly what you described, though.

> the former still holds, because at least `melpaBuild` generates paths like `share/emacs/site-lisp/elpa/anzu-0.52` which would not collide for different versions.

That's right, I didn't think about that.

> Unless there's an argument against it, I would prefer them to be completely hidden into `emacsPackagesNg` so as not to confuse users (and hydra).

They won't bother Hydra because they are just functions, but I agree they should not be exposed.
