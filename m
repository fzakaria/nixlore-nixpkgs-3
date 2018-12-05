From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 05 Dec 2018 13:39:47 +0000
Message-ID: <50316.c444488230@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-444488230
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the discussion at https://github.com/NixOS/nixpkgs/pull/42569 perhaps we should only unrevert the commit Eelco did, after we fully disable caching in `nscd`. I added Eelco's revert to the patchset again ...

I think we should merge this as is, and then  in a next PR:

1.  introducde `systemd-resolved`
2.  Disable positive caching of domains in `nscd`
3.  Remove all forms of restart triggers / cache invalidations of `nscd`
