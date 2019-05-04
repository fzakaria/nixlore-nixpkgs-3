From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: 0.1.9 -> 0.1.10
Date: Sat, 04 May 2019 12:29:46 +0000
Message-ID: <60456.c489322737@nixpkgs.nixlore.dev>
In-Reply-To: <60456@nixpkgs.nixlore.dev>
References: <60456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60456#issuecomment-489322737
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I get `pygobject3` from `python2Packages` and add it to `propagatedBuildInputs`, I get a different error, but I don't know how to fix it:
```
Traceback (most recent call last):
  File "/nix/store/cq48ifcx9fn661szn6p1g0ypz2da9h1m-arandr-0.1.10/bin/.arandr-wrapped", line 42, in <module>
    from screenlayout.gui import main
  File "/nix/store/cq48ifcx9fn661szn6p1g0ypz2da9h1m-arandr-0.1.10/lib/python2.7/site-packages/screenlayout/gui.py", line 28, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/pihxp7l6ib1rrizhb84x992in69r97sc-python2.7-pygobject-3.32.0/lib/python2.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
