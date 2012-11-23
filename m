From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Fri, 23 Nov 2012 11:12:43 +0000
Message-ID: <185.c10656693@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10656693
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now that I think about it more, having a buildPythonPkgWithoutDeps variant
> > is more explicit, and for package builders it is helpful to display the
> > easy_install error that it has failed to satisfy a particular dependency.
> > That error would never appear if --no-deps is the default.
> 
> I agree, it's great that pth files are created both ways, but in general we do
> want to know whether easy_install could find all dependencies, therefore by
> default without "--no-deps" and a second builder with "--no-deps".

i dont expect --no-deps to be used that often maybe something similar to
__noChroot should be made avaliable for default buildPythonPkg ...eg: __noDeps
and then this should be used in packages which cause circular dependency mess

finally i think we have a plan, somebody feels like merging this stuff in? if
nobody will do it in next 2 days i can do it on sunday. as we said first in
chaoflow/python branch to see if hydra screams at us and once sucessful we
merge it to nixpkgs/master
