From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Sun, 06 Dec 2015 15:10:44 +0000
Message-ID: <11503.c162322872@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-162322872
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> people are rewriting default MELPA expressions into emacs-packages.nix by hand, which, IMHO, makes merging something like #7986 harder every week, which pains me, since #7986 looked almost ready,

After #7986, we decided that the generated packages should not override the hand-written packages until they could be tested. In other words, the existing packages will be overrides on top of the generated packages (at least for a while). Therefore, I don't think this is a barrier to merging the generated packages. As you pointed out, there is the separate issue of rewriting the existing expressions to be overridable, but that doesn't have to happen at the same time.

> #7986 appeared and disappeared, it seems like emacs2nix is worked on, but what is the state of this?

I think I'll have the ELPA packages ready today. The MELPA packages will take a bit longer; I need to make a PR upstream to correct some bugs I found in the MELPA recipes.
