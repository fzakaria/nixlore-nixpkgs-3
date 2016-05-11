From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playonlinux can't find libgobject
Date: Wed, 11 May 2016 05:07:45 +0000
Message-ID: <14914.c218362971@nixpkgs.nixlore.dev>
In-Reply-To: <14914@nixpkgs.nixlore.dev>
References: <14914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14914#issuecomment-218362971
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a simpler repro is
```
[anders@gurney:~]$ nix-build -E 'with import <nixpkgs> { }; python.buildEnv.override { extraLibs = [ pythonPackages.wxPython28 ]; }'
/nix/store/mksl7hn3kzgjsdid9340ll8cvdwk9hd3-python-2.7.11-env

[anders@gurney:~]$ echo import wx | ./result/bin/python
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/mksl7hn3kzgjsdid9340ll8cvdwk9hd3-python-2.7.11-env/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/__init__.py", line 45, in <module>
    from wx._core import *
  File "/nix/store/mksl7hn3kzgjsdid9340ll8cvdwk9hd3-python-2.7.11-env/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/_core.py", line 4, in <module>
    import _core_
ImportError: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
```
