From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Tue, 23 Aug 2016 10:15:07 +0000
Message-ID: <15906.c241687957@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-241687957
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We solve part of this issue (losing connections) by using socket activation:

https://freedesktop.org/wiki/Software/systemd/DaemonSocketActivation/

but this only works if we can trust that the config uses port 80 and 443. I think this is a reasonable assumption for the automatic config but not so much otherwise. If people are interested I'll spend some time to create a PR with our local patches.
