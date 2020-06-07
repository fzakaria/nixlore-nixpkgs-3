From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: make available as application
Date: Sun, 07 Jun 2020 14:35:13 +0000
Message-ID: <86365.c640228289@nixpkgs.nixlore.dev>
In-Reply-To: <86365@nixpkgs.nixlore.dev>
References: <86365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86365#issuecomment-640228289
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I intend to revert this change.

Thanks for the heads-up!

 
> `python-packages.nix` is not just about providing importable modules, but it covers all packages that are meant for the development environment bound to a Python version. It's also why e.g. test runners are there (although granted, they typically provide importable modules as well, especially `pytest` nowadays).
> 
> [...] This is the motivation for the split between libraries _and_ dev tools in one hand, and Python programs in the other.

Ah. I wasn't aware of the grouping-together of dev tools with libraries, but I now understand it makes sense for dev tools that must use the same Python version and/or libraries as the project on (or in) which they're used.

By the way, does that go for [poetry](https://nixos.org/nixos/packages.html?attr=poetry&channel=nixpkgs-unstable), too? (Probably not, as the top-level `poetry` can be used to [work with several Python versions](https://python-poetry.org/docs/managing-environments/) within a project, which can be useful.)


> Black is _always_ used in a development environment.

I sometimes use black on code I don't otherwise "develop", but I guess that use-case might be somewhat exotic. (And I agree that just using black on that code is, in and of itself, also "development".)


> If you now create a dev env, and you use the top-level `black` as input that is going to be problematic.

Does (or might) `black` behave differently for different Python versions and / or with different libraries available in the environment? (I guess it could. I recently noticed that `isort` does, due to how it distinguishes between project-internal imports and third-party imports.) I do agree this PR should be reverted in either case, I just would like to better understand the consequences of using the top-level `black` it provided.
