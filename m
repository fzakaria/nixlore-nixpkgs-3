From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 12:28:30 +0000
Message-ID: <6662.c86005211@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-86005211
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just prefer not to deal with escaping, newlines, and stuff like that when we have a perfectly good format to use called nix :) but anyway, first I'll try to get it working and then we can figure out what format works best.

Also, I realized the host key is temporary but it still feels slightly wrong so someday I'd like to see if I can come up with a way to avoid putting it there. There's also the fact that autoscaling machines typically won't need NixOps to even SSH into them promptly so the two uses of user data are unlikely to overlap.

> On Mar 25, 2015, at 05:54, Eelco Dolstra notifications@github.com wrote:
> 
> Why should we change the format at all? It's just a bunch of name/value pairs, so it's possible to add new fields without breaking anything.
> 
> —
> Reply to this email directly or view it on GitHub.
