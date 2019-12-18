From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Wed, 18 Dec 2019 19:51:41 +0000
Message-ID: <74619.c567185619@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-567185619
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from a package manager standpoint, maintaining python2 is kind of a PITA due to all the backports 

Sure.  That is reasonable and understandable.  Note that from a package *user* standpoint, losing Python 2 is kind of a PITA due to inability to switch to Python 3 because of unported software.  So there is pain on both sides.

If Nixpkgs is going to drop Python 2 ASAP it would be nice for package users to know so we don't waste a huge amount of effort trying to make it work only to have that effort thrown in the trash.

> and a significant number of upstream packages have dropped support for python2 altogether

Personally, I wouldn't expect Nixpkgs to try to offer updated Python 2 packages for packages where upstream has dropped Python 2 support.  I would certainly hope that Nixpkgs would keep the last Python 2-supporting version of such libraries, though, until Python 2 support is completely removed (which I *do* assume will happen at some point, I just hope it's not too soon).

I don't know how feasible this is though, since I know the infrastructure generally merges the definitions of Python 2 and Python 3 packages in a single expression.  This is increasingly going to be a problem for anyone who still needs to use Python 2, though, and I hope that Nixpkgs can try to ease this pain rather than exacerbate it.
