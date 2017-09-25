From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Mon, 25 Sep 2017 00:17:25 +0000
Message-ID: <29290.c331750012@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331750012
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. I tested all iterations of my X Server services when opening this issue.

The problem really does appear to be PackageKit at this point. I tried disabling it with the override you suggested above, but it doesn't seem to have worked since I still get the same errors (this is back with GDM btw): https://gist.github.com/Sophia-Gold/9fb518967b9ef0264575e987ea173724.

Also, apologies but it appears I was looking at the wrong date in Git when I suspected GDM. The last build I can boot into, and the last using 16.09, was from May 22nd. Here's the log for my configuration.nix: https://github.com/Sophia-Gold/configuration.nix/commits/master. The only changes committed on that day and the following one involve disabling XMonad and adding some trivial packages.
