From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Tue, 03 Dec 2019 00:22:42 +0000
Message-ID: <74619.c560941274@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-560941274
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is more likely caused by the fact that zope is a namespace package, and in python2, this means that each package would have a "${python.sitePackages}/zope/__init__.py" file which extends the namespace so that all the packages can be traversed.

The problem is that python2 will fail if you add multiple zope packages (even transitively) because there will be a file collision.

I would personally just disable tests for python, unless zope is imported at runtime, then you would need to do a 'ignoreCollisions' in the nix-expression
