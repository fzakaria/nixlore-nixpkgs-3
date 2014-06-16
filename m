From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-scipy doesn't register properly in python's searchpatch
Date: Mon, 16 Jun 2014 18:51:26 +0000
Message-ID: <528.c46218678@nixpkgs.nixlore.dev>
In-Reply-To: <528@nixpkgs.nixlore.dev>
References: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528#issuecomment-46218678
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the nix package manager on debian. I run
```
nix-env -i python2.7-scipy-0.12.0
$ which python
/root/.nix-profile/bin/python
```
Then
```
ipython2
[snip]
In [1]: import numpy

In [2]: import scipy
---------------------------------------------------------------------------
ImportError                               Traceback (most recent call last)
<ipython-input-2-4dc45f4c0083> in <module>()
----> 1 import scipy

ImportError: No module named scipy
```
Weirdly if I run just python I can't even import numpy. Here's what I see:
```
python
>>> import os;os.environ
[...] 'PYTHONHOME': '/nix/store/jv3nlfgs0k939cf5wkq97ckpy5xwi3p2-python-2.7.6-wrapper' [...]
```
Still investigating ..
