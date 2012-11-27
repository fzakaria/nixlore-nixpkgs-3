From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Tue, 27 Nov 2012 10:14:55 +0000
Message-ID: <185.c10752350@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10752350
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cillianderoiste notifications@github.com writes:

> I think that the vast majority of the packages are also failing (or
> not being built) by hydra in trunk. I tried to work out which packages
> are being built from trunk and are not breaking in trunk and I ended
> up with only the following breakages:
> 
> bittorrent-5.2.2 calibre-0.8.51 python-pycurl-7.19.0 XtreemFS-1.3.0 
> 
> This is also not right, XtreemFS breaks in trunk too and there must be
> more, but I had a look at some of these. We could dump bittorrent
> anyway since upstream has changed to a non-free license and the
> tarball is also no longer available.

I upgraded XtreemFS to 1.4 which builds again.

> Calibre is very interesting:
> 
> http://hydra.nixos.org/build/3374297
> (..)
> Any ideas how to fix that? Should we be using the recursive-pth loader
> to fix up the python module paths before running `python setup.py
> install`?

Pretty sure that you only need to include setuptools in the build
dependencies.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
