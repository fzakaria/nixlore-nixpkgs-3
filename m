From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi frequently gives errors on `nixos-rebuild switch`
Date: Mon, 13 May 2019 22:48:48 +0000
Message-ID: <61424.c492014451@nixpkgs.nixlore.dev>
In-Reply-To: <61424@nixpkgs.nixlore.dev>
References: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424#issuecomment-492014451
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked, all 4 of those mounts are currently mounted and status says they were mounted 18 hours ago (when I did my `nixos-rebuild switch`).

So it seems like the error is basically "hey, these aren't mounted right now, so being asked to reload doesn't work" and then they mount anyway.

So I guess the question is, why weren't they mounted at the point where they were asked to reload? Is something unmounting them prior to the attempted reloads?
