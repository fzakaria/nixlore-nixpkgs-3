From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: add gptfdisk as a dependency
Date: Sat, 08 Jun 2019 05:02:40 +0000
Message-ID: <62757.c500095497@nixpkgs.nixlore.dev>
In-Reply-To: <62757@nixpkgs.nixlore.dev>
References: <62757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62757#issuecomment-500095497
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also like it if this could be covered by tests, but without being able to predict new features I'm not sure how to do that effectively.

It appears that they need `sudo`
* https://github.com/storaged-project/libblockdev/blob/c72b2bc7d904a83a916fc284aa66c1d9b9448977/Makefile.am#L124

Though that being needed isn't mentioned in the [documentation](http://storaged.org/libblockdev/ch03.html) I'd assume we couldn't run them without a vm in this case.

> As far as I can tell none of them involve creating/formatting filesystems. So I think we're probably safe just to patch the sgdisk path, although I'm happy to include the other utilities in the patch for completeness if you'd prefer.

I mentioned
> Wouldn't really make sense to carry a patch to hardcode everything though.

I'm assuming, and now with the information you've provided, this should be sufficient.
Just wanted to have a FTR that this possibility was addressed.
