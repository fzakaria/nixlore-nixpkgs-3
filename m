From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Tue, 17 Dec 2019 23:02:49 +0000
Message-ID: <75796.c566788540@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566788540
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> those doctests look to just demonstrate the package itself, but I'm familiar with machine learning notebooks which will bring in stuff like tensorflow, pytorch, scikit-learn, and other monoliths which the complexity is not trivial.

But as long as this package doesn't do that it shouldn't be an issue. If its a machine learning notebook, it will probably depend on tensorflow or one of its alternatives anyways.

> The analogous validation in pypi is running setuptools.setup(), then dumping stuff in site-packages :/
> 
> EDIT: more fairly worded. The ownership of correctness is more on the package maintainer that their package's setup.py correctly reflects which package versions they are compatible with. And the package installer is not responsible for doing any validation.

Not sure what you mean by that.

> @timokau are you okay with merging this?

I would much prefer to only ignore the tests in question or at least somehow make sure we re-enable the tests on the next update (a comment at a noticeable location would be enough).
