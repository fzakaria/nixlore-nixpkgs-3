From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Thu, 06 Apr 2017 00:03:51 +0000
Message-ID: <24570.c292031647@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-292031647
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to have some fun tracking this down, since infinite recursion in Nix tends to be "interesting".

It looks like 876a6d7f0384e3a4637beeb9f1458b2798cf2e3a combined with using the user's home directory causes the problem.  I might be misreading the trace, but it looks like for some reason finding sillyb's home directory is pulling in rpcbind.  Then, due to the commit above, rpcbind is creating an rpc user.  But since this affects the list of users, and we were already trying to compute a value on a user, this results in infinite recursion.

I may well be misreading this, but I'm going to ask @abbradar, who both has the relevant commit and appears to maintain rpcbind, to chime in and see if my logic makes any sense.

As a workaround, using a fixed path for mountRoot seems to solve the problem (at least, I start getting errors about a missing root device, so the evaluation at least seems to complete).
