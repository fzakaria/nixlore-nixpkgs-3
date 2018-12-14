From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Fri, 14 Dec 2018 23:54:05 +0000
Message-ID: <51980.c447513109@nixpkgs.nixlore.dev>
In-Reply-To: <51980@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#issuecomment-447513109
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/tests/munin.nix` disables a plugin via `ignore_file ^apc_nis$`, it would make sense to switch that over to the new module option. Regarding previous `ignore_file` way vs. deleting the plugins like your option does, will that make any difference for munin? There is no other way for plugins to be enabled than linking them to `/etc/munin/plugins`, right?

Overall, this gives the munin the necessary portion of care, and shrinks my `extraConfig` to 1/8th. Did not test `extraAutoPlugins`, though.
