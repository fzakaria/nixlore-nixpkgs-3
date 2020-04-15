From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Wed, 15 Apr 2020 01:44:40 +0000
Message-ID: <85043.c613767376@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613767376
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae I've now tried out a few different common `cgi` setups and they are running fine without a `root` main process. I'm not convinced a `keepRoot` option is a good idea as it **really** encourages users to develop web applications and software in a way that even upstream has declared as "legacy". I support a large amount of "legacy" software, so I want it to be easy to run the master process as `root`... but I don't want to feel like NixOS (or upstream) is encouraging me to do so. Having a single line of configuration required to run as `root`, `systemd.services.httpd.serviceConfig.User = lib.mkForce "root";`, seems like the perfect mix of "this isn't cumbersome" and "are you sure you want to do this?".

I called this branch `httpd-2020` because it is the year 2020 and I want to promote server configuration that reflects this, not server configuration that would make you think it is 10-15 years ago :man_shrugging:
