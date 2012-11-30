From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Fri, 30 Nov 2012 00:14:13 +0000
Message-ID: <185.c10872903@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10872903
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cillianderoiste notifications@github.com writes:

> > Well, the one that needed preConfigure should still be broken, as I only
> > reverted your commit, but failed to deliver the preConfigure fix in
> > buildPythonPackage.

preConfigure is now supported by buildPythonPackage

> I had already checked the packages which build in hydra trunk but fail
> in python-rework, so yesterday I also checked the packages which break
> in python-rework but which aren't built in hydra trunk. Many of them
> fail because the source is no longer available at the URL, some also
> have compilation errors, but nothing looks like it is related to the
> rework changes. I think we could safely remove all of these jobs
> (about 200 in total) from the hydra expression for python-rework.

Feel free to remove these from pkgs/top-level/release-python.nix.

> I didn't look at the configurePhase stuff, and I still don't
> understand why setuptools is now required for some packages.

configurePhase is solved.

setuptools: We use easy_install to install python distributions. That
leaves a easy_install.pth and site.py file. easy_install.pth we rename
to ${name}.pth and the site.py we remove. That removing is new, but the
site.py is needed to process pth files.

For now, as it was only few packages, adding setuptools was the right
way to go - I think. In the future we should consider to include our new
recursive pth loader - as you suggested.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
