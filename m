From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] emacs-packages: Drop deprecated package sets
Date: Fri, 09 Aug 2019 01:26:59 +0000
Message-ID: <66301.c519743353@nixpkgs.nixlore.dev>
In-Reply-To: <66301@nixpkgs.nixlore.dev>
References: <66301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66301#issuecomment-519743353
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, leaving garbage in the tree until some later PR seems counterproductive to me.

IMHO, ideally, this would be done as a bunch of separate commits replacing old `emacsPackages` with aliases in `emacsPackagesNg` (while removing the original ad-hoc expressions), followed by a rename `emacsPackagesNg -> emacsPackages`.

But given that nobody did that for two+ years, one big rename, as done here, is probably fine. But only when done with aliases.

> And while I'm a fan of aliases for backwards compat the current names we have are not matching well to the emacs ecosystem and I would rather drop them once and for all than having to keep aliases around for an eternity.

Well, yes, but sudden drops of attributes are uber-annoying when you need to build the same `configuration.nix` against several revisions of `nixpkgs`. Which is a rather common use case: e.g., you want to build against both latest release and `master`, you want to bisect over a span of revisions of `nixpkgs`, etc etc.
