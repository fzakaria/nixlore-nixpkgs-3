From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Wed, 29 Jul 2020 17:27:35 +0000
Message-ID: <80198.c665797657@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-665797657
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Thanks. I don't use a desktop manager. I simply have `xserver.enable = true` and `xserver.windowManager.stumpwm.enable = true`.

With those 2 options, everything is fine and I get the expected X pinentry. I guess the GTK3 flavor.

When I also set `xserver.displayManager.startx.enable = true` in addition to those 2 options, I no longer get an X pinentry.

Do you think the logic of GnuPG you pointed to is behind this issue? I would naively think `xserverCfg = config.services.xserver` should not change by enabling `startx`.

Edit: I should also explain I'm starting X by running `startx`, and my `.xinitrc` just contains a line: `exec stumpwm`.
