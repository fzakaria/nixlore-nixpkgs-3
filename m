From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 03:56:32 +0000
Message-ID: <21991.c278851497@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278851497
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, LD_PRELOAD is a hack and if we can get rid of it, we should. I thought I tried something like that, but I couldn't get the python to do the right thing.

Regardless of what we do about that, I still don't see how this change would affect anything other than components using pyscard.  It should not affect GPG as far as I can tell. 

It seems more likely that the upgrade from 1.8.17 -> 1.8.20 for pcsclite https://github.com/NixOS/nixpkgs/commit/4acd692bd064a2113bce1da43bbb84f8ffa4d300
is causing people problems.

I haven't had my Yubikey very long, so I'm not sure how stable it used to be.  I hadn't noticed the problem with gpg being unable to access the card until I used it on the road with my laptop and was using the suspend/hibernate more than I usually do.
