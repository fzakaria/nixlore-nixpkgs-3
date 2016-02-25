From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Thu, 25 Feb 2016 16:54:00 +0000
Message-ID: <12141.c188875803@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-188875803
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Have you got any new ideas for this?

To summarize:
- buildout-generated scripts are broken, because of setuptools' namespace package `__init__.py`'s being removed by wheel packaging; workaround would be to not rely on buildout-generated scripts or wrap them to have all packages in PYTHONPATH
- Yet, because of z3c.autoinclude using (copied) setuptools' `find_packages`, Plone will remain broken until `__init__.py`'s reappear or z3c.autoinclude is fixed to find packages without namespace `__init__.py`'s (but because that's not fixed even in setuptools itself, it's hard to guess the "right" solution without side-effects).

Yet, one workaround, you proposed, was to design something for installing Plone-requirements as a bundle (to them into a single nix package). I think, also @garbas had some similiar idea for installing a bunch of packages from requirements.txt.

I could arrange some time to work around this in the next week (the 1st week of March), but I'm not yet familiar enough with Nixpkgs' python packaging internals to get forward alone.
