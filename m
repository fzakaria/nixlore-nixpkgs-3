From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to purge a packages state?
Date: Mon, 21 Mar 2016 10:18:49 +0000
Message-ID: <14099.c199212427@nixpkgs.nixlore.dev>
In-Reply-To: <14099@nixpkgs.nixlore.dev>
References: <14099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14099#issuecomment-199212427
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat certainly! Yet what happens to state that gets stale because the package that introduced that state was removed? Are you guaranteed that the state is going to work across versions even with multiple intermediate ones skipped?

This is probably getting even tricker as you have to keep track of the state introduced by each package (as future package might introduce different state, and won't be able to clean up state left behind by previous versions).

And you also run into the following issue:

Say version `A` introduces sate: `[W,X,Z]`, and version `B` introduces state: `[X, Y]`.

When going from `A` to `B`, would you want to have `[W,Z]` purged? If it's not used with `B` anymore, it could be considered garbage, I assume? This is certainly quite a hard thing to get right.
