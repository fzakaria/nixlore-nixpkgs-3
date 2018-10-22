From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] nixos/emby: use the dataDir option
Date: Mon, 22 Oct 2018 12:44:03 +0000
Message-ID: <48150.c431824479@nixpkgs.nixlore.dev>
In-Reply-To: <48150@nixpkgs.nixlore.dev>
References: <48150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48150#issuecomment-431824479
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want/need to backport the version bump also?
> Or was the goal to backport just the last 2 commits ("use the dataDir option" and "delete programData hardcode in pkg") ?
> 
> Naive question really, I did not follow previous work

Yes and yes.

I've tested in a vm with the 18.09 release and switching to this version hasn't caused any problems.
There was this [issue](https://github.com/MediaBrowser/Emby/issues/3438) but it was worked around with https://github.com/NixOS/nixpkgs/pull/48150/commits/cfd6ace6bfcff94a0be8cabb37d719039384c81b. The upstream fix will be in the next release.

`dataDir` fix is also pertinent because its use was non-functional.
