From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Wed, 16 Apr 2014 22:21:44 +0000
Message-ID: <492.c40659901@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-40659901
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the following works:

```
virtualenv py27; PYTHONHOME=/nix/store/v96gd7xfgr9llf3kj968wlppcmvfsqx8-python-2.7.6-wrapper py27/bin/python -c "import sqlite3"
```

I was thinking about patching the virtualenv generated site.py to add the relevant path(s) to sys.path. It's amazing, but the contents of site.py are actually inline, and compressed: https://github.com/pypa/virtualenv/blob/develop/virtualenv.py#L1847 so that could be tricky.

Perhaps modifying it after it gets written out https://github.com/pypa/virtualenv/blob/develop/virtualenv.py#L1193 (using python, patched into the virtualenv.py file via the nix expression) would work, but it's all a bit crazy. The code would need to get the path to the wrapper for the version of python specified e.g. `virtualenv --python=python2.7` and then possibly add the corresponding lib/pythonX.X/site-packages to sys.path, and maybe also process the .pth files.

Maybe there's an easier way to tell it to do whatever python normally does with PYTHONHOME. Unless there are better ideas, I'll play around with that a bit.
