From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Fri, 23 Nov 2012 14:09:15 +0000
Message-ID: <185.c10660412@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10660412
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peter Simons notifications@github.com writes:

> I am sorry for being dull, but I don't understand why this patch
> should not be merged right now. I realize that there is more work on
> Python to be done, but I don' t see why that should block this patch
> from being merged?

In this pull request currently three issues are target:
- alway-unzip - ok
- disable download feature distutils - cillian and me think that this
  should be done only during module installation, we are working on the
  patch.
- --no-deps leads to easy_install not being helpful about missing
  dependencies. We only want that in rare case of circular dependencies,
  not in general.

Merging this pull request would lead to massive rebuilds which I think
are not justified for the current outcome.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
