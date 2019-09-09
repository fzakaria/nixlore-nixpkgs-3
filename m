From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 13:21:29 +0000
Message-ID: <68327.c529471255@nixpkgs.nixlore.dev>
In-Reply-To: <68327@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#issuecomment-529471255
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick feedback guys!

Regarding the farmconfig, I currently only run single wiki instance so I don't need it, though easy way of running multiple instances seemed like a nice thing to have. I see several possibilities here:
* switching to vassal-per-instance if @danieldk wants to use or even help maintain this module
* switching to private uWSGI instance, or some other application server, to take advantage of systemd sandboxing
* forcing single instance, as that's what most users want and it's still quite easy to run multiple instances using NixOS containers

What do you think?

Changes:
* fix `all-tests.nix`
* wrapped `services.uwsgi.plugins` in `mkDefault`, removed setting `services.uwsgi.moin.instance.vassals.moin.pythonpath` as it had no effect
