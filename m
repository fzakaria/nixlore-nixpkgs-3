From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 10:53:32 +0000
Message-ID: <5848.c70475777@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70475777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your points @peti  , basically you just don't need it.
Well, those who don't need this feature simply don't enable it in their `/etc/nixos/configuration.nix` :-)

There are thousands of other things that I don't need, but they are there. And this is good, because I can never know when I will need something. The idea is to have an option. Yes, one can say there is always an option to write your own .nix service module, but that's not handy when time is limited.

The `/etc/rc.local` is old school, and it doesn't go with the idea of `systemd`.
However, I do use it and I do know people who need and use it. 
Also, I already was explaining my reasons here https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70404577  and @7c6f434c made his point there too.

**Upd** regarding the `boot.postBootCommands`, I already point out why it is not something that I need https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70410911   ;   it runs commands just before the systemd, which is way too early
