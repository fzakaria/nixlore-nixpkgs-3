From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Tue, 27 Nov 2012 00:31:00 +0000
Message-ID: <185.c10741243@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10741243
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the vast majority of the packages are also failing (or not being built) by hydra in trunk. I tried to work out which packages are being built from trunk and are not breaking in trunk and I ended up with only the following breakages:

bittorrent-5.2.2 calibre-0.8.51 python-pycurl-7.19.0 XtreemFS-1.3.0 

This is also not right, XtreemFS breaks in trunk too and there must be more, but I had a look at some of these. We could dump bittorrent anyway since upstream has changed to a non-free license and the tarball is also no longer available.

Calibre is very interesting:

http://hydra.nixos.org/build/3374297

It's an import error:

```
ImportError: No module named dateutil.tz
```

The path to dateutil in env-vars pointed to the right place /nix/store/supercalifragilistic-python-dateutil-1.5 but I think that the important difference is the site.py is removed in the python-rework branch:

```
$ ls /nix/store/74bjn8sy4msxs74l9b82pab608is5xj1-python-dateutil-1.5/lib/python2.7/site-packages/
dateutil-1.5.pth  python_dateutil-1.5-py2.7.egg
```

Any ideas how to fix that? Should we be using the recursive-pth loader to fix up the python module paths before running `python setup.py install`?

The python-pycurl error: http://hydra.nixos.org/build/3374301

I don't see how it's related to the python changes but it looks OK in trunk:

http://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.pycurl
