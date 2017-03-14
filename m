From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Tue, 14 Mar 2017 10:10:32 +0000
Message-ID: <23855.c286376919@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-286376919
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17.03 I get:
```
>>> from ipykernel.kernelspec import RESOURCES
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/8r6ffh4n5kwvlh4q4cpvsvj97gsqcys7-python2.7-ipykernel-4.5.2/lib/python2.7/site-packages/ipykernel/__init__.py", line 2, in <module>
    from .connect import *
  File "/nix/store/8r6ffh4n5kwvlh4q4cpvsvj97gsqcys7-python2.7-ipykernel-4.5.2/lib/python2.7/site-packages/ipykernel/connect.py", line 13, in <module>
    from IPython.core.profiledir import ProfileDir
  File "/nix/store/qzjdh37vpaiyrdv9h3iw2cxqbpaiixlr-python2.7-ipython-5.2.1/lib/python2.7/site-packages/IPython/__init__.py", line 48, in <module>
    from .core.application import Application
  File "/nix/store/qzjdh37vpaiyrdv9h3iw2cxqbpaiixlr-python2.7-ipython-5.2.1/lib/python2.7/site-packages/IPython/core/application.py", line 25, in <module>
    from IPython.core import release, crashhandler
  File "/nix/store/qzjdh37vpaiyrdv9h3iw2cxqbpaiixlr-python2.7-ipython-5.2.1/lib/python2.7/site-packages/IPython/core/crashhandler.py", line 28, in <module>
    from IPython.core import ultratb
  File "/nix/store/qzjdh37vpaiyrdv9h3iw2cxqbpaiixlr-python2.7-ipython-5.2.1/lib/python2.7/site-packages/IPython/core/ultratb.py", line 128, in <module>
    from IPython.utils.terminal import get_terminal_size
  File "/nix/store/qzjdh37vpaiyrdv9h3iw2cxqbpaiixlr-python2.7-ipython-5.2.1/lib/python2.7/site-packages/IPython/utils/terminal.py", line 22, in <module>
    from backports.shutil_get_terminal_size import get_terminal_size as _get_terminal_size
ImportError: No module named shutil_get_terminal_size
```
after
```
$ nix-shell -p python2Packages.notebook -I nixpkgs=.
```
This test was mentioned at https://github.com/jupyter/notebook/issues/1280#issuecomment-203194205.
