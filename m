From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 00:47:53 +0000
Message-ID: <45717.c416786445@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-416786445
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because as an end user, once I've written something with a language/library/tool $thing and I have it working, I want it to stay working.

If/when I'm going to upgrade $thing I do it to get bugfixes, new features or to keep getting support from upstream at all. What I don't want to get is to find out I have to go spend time changing my code just to have it working just like it worked before. Especially not if the next day I find some problem with the new version of $thing and can't just downgrade back to the old $thing because now I've changed my code to use the new names the old $thing lacks.

Of course sometimes it's hard or impossible avoid (potential) breakage, e.g. when splitting a package into multiple outputs you really can't do anything sensible to prevent usages like `-I${libfoo}/include` from breaking. But this case is different, it's like, three lines of `inherit buildPlatform hostPlatform targetPlatform;` you need to keep around to not break existing code.

Likewise, when some things like the cross stuff are in the flux, it's more ok to change them. But these ` stdenv.system == "i686-linux"` sort of checks are not new or uncommon, even the oldest release (13.10) has hundreds of those. So by now there's quite a bunch of people who know this interface which has stayed the same for 5 years. Renaming it to something else just for the sake of renaming is just huge collective waste of time for everyone to learn the new stuff.
