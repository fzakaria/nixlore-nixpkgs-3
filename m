From: "dlukes" <dlukes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Sat, 21 Nov 2015 18:32:08 +0000
Message-ID: <10597.c158670835@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-158670835
X-GitHub-Login: dlukes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make matters worse, it looks like different python packages have more than one way of doing it (no pun on perl intended). See for instance `nix-env -ri python python2.7-flask` (I'm on NixOS version `15.09.343.1b83abb (Dingo)`, btw):
``` python
>>> import flask
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/home/dvl/.nix-profile/lib/python2.7/site-packages/flask/__init__.py", line 19, in <module>
    from jinja2 import Markup, escape
  File "/nix/store/q8hxg7pvsnrax4jk141cbqx68m0jx33w-python2.7-Jinja2-2.7.3/lib/python2.7/site-packages/jinja2/__init__.py", line 33, in <module>
    from jinja2.environment import Environment, Template
  File "/nix/store/q8hxg7pvsnrax4jk141cbqx68m0jx33w-python2.7-Jinja2-2.7.3/lib/python2.7/site-packages/jinja2/environment.py", line 13, in <module>
    from jinja2 import nodes
  File "/nix/store/q8hxg7pvsnrax4jk141cbqx68m0jx33w-python2.7-Jinja2-2.7.3/lib/python2.7/site-packages/jinja2/nodes.py", line 18, in <module>
    from jinja2.utils import Markup
  File "/nix/store/q8hxg7pvsnrax4jk141cbqx68m0jx33w-python2.7-Jinja2-2.7.3/lib/python2.7/site-packages/jinja2/utils.py", line 520, in <module>
    from markupsafe import Markup, escape, soft_unicode
ImportError: No module named markupsafe
```
Unlike numpy (see [OP](https://github.com/NixOS/nixpkgs/issues/10597#issue-113213737)), flask is reachable after installation, and even some of the dependencies which were fetched automatically (jinja2). Others (like markupsafe), however, are not, and have to be specified manually. Which is why `import flask` above ultimately fails, but if you do `nix-env -ri python python2.7-flask python2.7-markupsafe python2.7-Jinja2 python2.7-itsdangerous`, it succeeds.

Why `-r`? Because `sys.path` changes depending on whether numpy (and perhaps other packages?) is installed. This is perhaps the most confusing thing about this... Without numpy, `sys.path` contains directories under `~/.nix-profile/lib/` (where flask et al. are symlinked, with some dependencies linked automatically and some having to be requested explicitly, as explained above); with the numpy package installed, these directories are gone from `sys.path` (and numpy is not even symlinked there).

**This really should be made consistent somehow**, if at all possible. I guess the problem is that this is entirely up to the author of the python package in question, and if I understand it correctly, there are several competing tools for generating nixpkgs from PyPI?

To round the confusion off, when python is installed as a system package and flask via nix-env, flask is unreachable once again because the directories under `~/.nix-profile/lib/` are gone from `sys.path` once more (even though flask is symlinked there).

Again, all of this works flawlessly with perl. System-installed packages are consistently symlinked under `/run/current-system/sw/lib/perl5/site_perl` or similar, user-installed ones under `~/.nix-profile/lib/perl5/site_perl`. Granted, currently, it works at the expense of the dirty trick with setting `$PERL5LIB` to point to these directories, but as said before -- these paths could also be hardcoded when compiling the perl interpreter.

A similar solution for python would go a long way towards alleviating the concerns described in this thread, and would be consistent with the principle of least surprise.
