From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Tue, 10 Dec 2019 18:47:05 +0000
Message-ID: <74619.c564176236@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-564176236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, so it still seems to me like setuptools-check-hook uses the wrong Python environment to run the test suite and it only works by accident for most packages.

That's quite a claim :) During a build the environment is composed using `PYTHONPATH`, which does not extend the site packages listing and thus does not consider `.pth` files. A possible solution is to go for `NIX_PYTHONPATH` instead if that is relevant (which is a change I intend to make but which also has a downside). Another issue that matters is the current working directory when running tests. By default that is the build directory, and that sometimes causes issues as well.
