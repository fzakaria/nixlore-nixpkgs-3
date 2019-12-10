From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Tue, 10 Dec 2019 19:15:15 +0000
Message-ID: <74619.c564191289@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-564191289
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, so it still seems to me like setuptools-check-hook uses the wrong Python environment to run the test suite and it only works by accident for most packages.
> 
> That's quite a claim :) During a build the environment is composed using `PYTHONPATH`, which does not extend the site packages listing and thus does not consider `.pth` files.

Since .pth files are part of the way the Python import machinery works, not having support for them during the build seems like a legitimate shortcoming of Python support in Nixpkgs and so the "accident" of most Python packages working in Nixpkgs seems legitimate - they will be broken if they use a standard, supported Python feature.

That said, let me apologize if I gave any offense by describing the situation that way.  I know Python's build, packaging, and import systems are complex and contain many edge cases and were all designed for systems not very like Nixpkgs.  I know a lot of work has gone into Nixpkgs' support of Python and I'm just trying to get to the bottom of why this particular case doesn't work so I can continue to leverage the amazing power of Nixpkgs in my projects.  So, again, my apologies about my choice of language and my thanks for your efforts in general and on this issue specifically.

> A possible solution is to go for `NIX_PYTHONPATH` instead if that is relevant (which is a change I intend to make but which also has a downside). 

Is the downside documented anywhere so I could take a look?  Or do you feel like explaining here?  Maybe I can contribute to that effort somehow.  I've seen `NIX_PYTHONPATH` in the course of investigating this issue and I have some general idea of what it does but I still don't have the _whole_ Nixpkgs Python build system in my head (probably not anything close to it).

> Another issue that matters is the current working directory when running tests. By default that is the build directory, and that sometimes causes issues as well.

Indeed.  Since this depends on details of the particular package being tested, I imagine Nixpkgs would need to address it by allowing packages to declare how they need their tests run.
