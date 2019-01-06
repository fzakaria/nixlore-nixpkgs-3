From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile again
Date: Sun, 06 Jan 2019 12:01:09 +0000
Message-ID: <53448.c451736244@nixpkgs.nixlore.dev>
In-Reply-To: <53448@nixpkgs.nixlore.dev>
References: <53448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53448#issuecomment-451736244
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce in a VM (at 201d739b0ffbebceb444864d1856babcd1a666a8). In particular logging out and in works, also while being attached through ssh, so I'd say the fix still works, but there's some other bug which results in the same kind of failure.

I've seen it pop up randomly a few times (mostly after gnome-shell have crashed), but then logging out and in again would fix the issue IIRC. Tried to reproduce this too without luck.

If you're able to reproduce reliably running `systemctl --user show-env` could be useful.
