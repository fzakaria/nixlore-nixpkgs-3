From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Tue, 10 Dec 2019 17:05:09 +0000
Message-ID: <74619.c564132359@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-564132359
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it was never reasonable to expect `nix-shell -p python2.pkgs.zope_interface --run 'python -c "import zope.interface"'` to work at all?  A more reasonable package expression is perhaps something like `python2.withPackages (ps: [ ps.zope_interface ])` and, interestingly, this still works - though I still don't quite know why.

Is that really a more reasonable expression to use?  If so, does it have any bearing on this problem at all?  Is there some way to get that kind of python environment created for use when building packages that run into this issue?

It seems like setuptools-check-hook picks the base Python package and runs the Python executable  from that without setting up a Python environment.  Somehow this kinda mostly sorta works but it's different from the recommended way to _actually_ use Python on NixOS.

Maybe it should change?  Or, maybe I've seen some noise about setuptools-check-hook being bad and old and on its way to deprecation and there is some alternative that packages can already switch to now which works in this case.
