From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: support python2
Date: Sun, 30 Apr 2017 16:30:38 +0000
Message-ID: <25261.c298242160@nixpkgs.nixlore.dev>
In-Reply-To: <25261@nixpkgs.nixlore.dev>
References: <25261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25261#issuecomment-298242160
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can discuss having a ipython = if isPy27 then ipython_5 else ipython_6; instead of overriding the attribute (e.g. through an overlay) but in any case the expression for 5 has to be in a separate file as is common in the Nixpkgs repo.

Ok, see the updated pull request. (I prefer `ipython5` to `ipython_5` because it is much more common to append the major version without underscore, and `ipython` to `ipython_6` because there would be no `ipython_6` without the need to support Python 2.7.)

> Only dependents of ipython are the kernel ipykernel and some other Jupyter packages.

There are at least ipdb, ipdbplugin, spyder…

> The next version of the notebook is going to drop 2.7 support.

Ok, but is there consensus that nixpkgs should drop support for a Python 2.7 version of the package as soon as upstream releases a version of the package incompatible with Python 2.7? What if upstream still maintains a Python 2.7 branch with bugfix releases? I'd guess that quite a lot of people need IPython Notebook for Python 2.7 (maybe more than for Python 3).
