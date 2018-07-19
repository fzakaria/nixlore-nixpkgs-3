From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Thu, 19 Jul 2018 21:06:37 +0000
Message-ID: <43755.c406414457@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406414457
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should those overlaps in namespaces be considered an issue and fixed? They lead to pretty subtle bugs...
> 
> They're annoying, but package names eventually will overlap. That's one reason why we use namespaces.

That's true. Maybe the python (and similar) infrastructure's `callPackage` should refuse to pick a package if there are multiple options and force the user to specify one explicitly. No idea if that's technically feasible though.

> > Are there reasons for this? Wouldn't it be nicer to treat python pkgs and "regular" pkgs as uniformly as possible?
> 
> Python libraries belong in the Python package set. That way we're also preventing possible naming collisions.

But the name collision still happened this way. Probably I'm just idealizing in my thinking that implementation language should be an implementation detail :)

> > Also if `fix -> fix'` isn't acceptable, can't we use the same mechanism overlays use to make it possible to do deep overrides from within nixpkgs? Its not a unique sage problem, sage just needs it at a bigger scale than most packages. `pythonPackages` offers it, why not `nixpkgs`?
> 
> We are using the same mechanism: the package set we've defined here is exactly the same. The issue is that we need to re-evaluate the main package set. In order to do that, we need to access it, and there's two ways: the method you originally proposed, and attaching it to the evaluated package set as `__unfix__` with `fix'`.

That makes sense, I didn't consider that the original proposal just "fixed" this issue by re-importing.
