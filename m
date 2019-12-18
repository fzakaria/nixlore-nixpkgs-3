From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Wed, 18 Dec 2019 09:11:30 +0000
Message-ID: <75796.c566943926@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566943926
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure what you mean by that.
> 
> doing a `pip install fpylll` doesn't require much validation

Right, but that installs fpylll in a very similar context in which upstream has (hopefully) tested it. The context on NixOS may differ.

> > I would much prefer to only ignore the tests in question or at least somehow make sure we re-enable the tests on the next update (a comment at a noticeable location would be enough).
> 
> The unit tests run and pass, for me, this gives high confidence that the python package is usable in every scenario the authors intended it to be usable in.

My point is that you can't rely on all the "juicy" tests be unit tests. For example in sagemath, pretty much everything is a doctest. They are very simple to write during development. If now in the future most new tests in fpylll would be unit tests, we'd skip over a significant part of the testsuite.


But since arguing in hypotheticals is not really helpful, we could ask upstream. @malb, do you think fpylll's doctests are important for distribution purposes (validating that the package has been successfully installed and is compatible with its dependency version), or are the unit tests sufficient?
