From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Wed, 06 May 2020 14:41:28 +0000
Message-ID: <86036.c624690236@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624690236
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Right, and I admire your determination, but maybe it would be better not to waste your precious time on something that will eventually get fixed in a few week's time
> 
> Wait - I thought you were registering a complaint. If you're just looking for how to patch go1.13 back in, just rebase on master, then running
> 
> ```
> git revert --edit 3e0aa4af2da4e4010cd9011aaa125fed7ca220e6
> ```
> 
> should add it back for you, just drop the terraform fixes and everything should be g2g.

I was :) - I'd like to have this working in master, too. But that would mean reintroducing go1.13 i.e. reverting this MR.

> > And what if there are other packages (which we do not know of yet) affected by this change?
> 
> Thankfully grep works pretty well to verify this :)

There could be packages that do build but don't work (same as it's with blockbook).
