From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Wed, 06 May 2020 00:27:22 +0000
Message-ID: <86036.c624378043@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624378043
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, and I admire your determination, but maybe it would be better not to waste your precious time on something that will eventually get fixed in a few week's time

Wait - I thought you were registering a complaint. If you're just looking for how to patch go1.13 back in, just rebase on master, then running
```
git revert --edit 3e0aa4af2da4e4010cd9011aaa125fed7ca220e6
```
should add it back for you, just drop the terraform fixes and everything should be g2g.

>And what if there are other packages (which we do not know of yet) affected by this change?

Thankfully grep works pretty well to verify this :)
