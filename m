From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Thu, 19 Jul 2018 20:38:03 +0000
Message-ID: <43755.c406406669@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406406669
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should those overlaps in namespaces be considered an issue and fixed? They lead to pretty subtle bugs...

They're annoying, but package names eventually will overlap. That's one reason why we use namespaces.

> Are there reasons for this? Wouldn't it be nicer to treat python pkgs and "regular" pkgs as uniformly as possible?

Python libraries belong in the Python package set. That way we're also preventing possible naming collisions.

> Also if `fix -> fix'` isn't acceptable, can't we use the same mechanism overlays use to make it possible to do deep overrides from within nixpkgs? Its not a unique sage problem, sage just needs it at a bigger scale than most packages. `pythonPackages` offers it, why not `nixpkgs`?

We are using the same mechanism: the package set we've defined here is exactly the same. The issue is that we need to re-evaluate the main package set. In order to do that, we need to access it, and there's two ways: the method you originally proposed, and attaching it to the evaluated package set as `__unfix__` with `fix'`.
