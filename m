From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Apply packageOverrides package-by-package
Date: Sun, 18 Oct 2015 12:52:17 +0000
Message-ID: <9400.c149008659@nixpkgs.nixlore.dev>
In-Reply-To: <9400@nixpkgs.nixlore.dev>
References: <9400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9400#issuecomment-149008659
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit rewrites the package recursion so that, rather than a package expression seeing all of the un-overriden packages, it sees all of the overriden packages except for the package that is currently being evaluated.

Why do we have to do that?  I would expect that we could manage to avoid recursive dependencies manually without having to rely on the package dependencies?

From what I understand, this means that one can override one package at a time, but not multiple one.  Basically this sounds like an old VCS issues (CVS) where revisions were per-file and not per-set of changes.

I would prefer if we could avoid automation of work-around, when there is an issue in terms of definition.  Being able to define a set of packages extending the previous one (extending) is as useful as being able to replace a set of packages as a replacement (overriding) of the previous one (bootstraping).
