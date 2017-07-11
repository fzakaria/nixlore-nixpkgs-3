From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When to rebase, and when not to?
Date: Tue, 11 Jul 2017 10:28:17 +0000
Message-ID: <27298.c314402725@nixpkgs.nixlore.dev>
In-Reply-To: <27298@nixpkgs.nixlore.dev>
References: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298#issuecomment-314402725
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lukego, good question.

>  Is it possible to merge this branch directly onto master or does it need to be rebased first?

The important and tricky thing, is that our contribution guidelines ask that 1 package upgrade = 1 commit. Looking at this specific history, in particular I'd expect to see the following commits (if not all of them) squashed in to the one "pharo: 5.0 -> 6.0" commit:

> pharo6: Minor fixes and cleanups
> pharo: Removed obsolete duplicate ofwrapper.sh
> pharo: More quoting
> pharo: Add missing file: vms.nix

That said, the important operation here isn't necessarily a rebase, but a squash.

> If I rebase the branch then I run the risk of creating tricky conflicts for anybody else who has merged this branch (and indeed for myself on other branches where I have merged this change.)
> Generally looking for a Git workflow that allows me to merge topic branches before they have landed on master, and without getting burned by rebases rewriting the commit IDs after I have already merged.

I'm not certain how to handle this, but it certainly seems at least somewhat at odds with our contribution guidelines of 1 update being 1 commit :( . Another important way it is also at odds with NixOS in general is if somehow your branch gets out of sync from nixpkgs near the "core" -- stdenv, the binary cache won't be effective for you anymore.

Personally, I rebase my public PRs constantly, responding to feedback and improving them mostly 'in place'. That said, I have no interest in maintaining my own branch for my own use, nor do I consider my branches long running in any way. I would be surprised if anyone was pulling my branches for incorporation in to their own branch.

I consider PRs to be more like sending patches over email: they don't exist in a "long running branch" because they're just in email. They're only fixed in time and immutable once they get pulled by the maintainer and incorporated in to an upstream long running branch. It is just (IMO) a bit of an accident that GitHub made all our emails out on the public stage of public branches :)

One option here would be I can do the squashing of your commits and push the single change to master. It will then say "Author: lukego, Commiter: grahamc". I'm not sure that solves anything but your own branch not being rebased, though.

What do you think?
