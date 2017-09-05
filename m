From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 10:34:40 +0000
Message-ID: <27083.c327137669@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327137669
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is right now, I have several packages that are duplicated from both stable and regular melpa which breaks things.

The way I see it, there are two options:

1) Always install dependencies from the same set but don't pull in an older package. Examples:
- Package A in melpa depends on package B..
- Package C in stable also depends on package B.
Package B should only be pulled in once and it should be the one from Melpa.

2) Support priorities the same way that emacs (or rather ```package-install```) does so the user can explicitly choose priorities.
