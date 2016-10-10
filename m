From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Mon, 10 Oct 2016 19:00:30 +0000
Message-ID: <19309.c252714156@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-252714156
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. Very quick testing says this is very promising.

Fixes https://github.com/NixOS/nixpkgs/issues/492 and https://github.com/NixOS/nixpkgs/issues/7134
```
$ /nix/store/b69qg3a33p8pdlhwr4klwgq081wgdq26-python2.7-virtualenv-15.0.3/bin/virtualenv  fooooo
New python executable in /home/ielectric/dev/nixpkgs/fooooo/bin/python2.7
Also creating executable in /home/ielectric/dev/nixpkgs/fooooo/bin/python
Installing setuptools, pip, wheel...done.

$ cd fooooo/

$ bin/python
Python 2.7.12 (default, Jun 25 2016, 21:49:32) 
[GCC 5.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import sqlite3
>>> sqlite3
<module 'sqlite3' from '/nix/store/3vg24ijz3bc3fjsgpr8zarrsnfadg0f0-python-2.7.12/lib/python2.7/sqlite3/__init__.pyc'>
```
