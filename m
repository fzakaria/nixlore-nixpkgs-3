From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 02:23:58 +0000
Message-ID: <68383.c529740624@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529740624
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/set-environment` isn't sourced when starting display-managers (or any other services for that matter). It's done straight from systemd with a fairly minimal environment:
https://github.com/NixOS/nixpkgs/blob/b27da0dde7e1ebe3e327c17160d1b03a11f9efe1/nixos/modules/services/x11/xserver.nix#L667-L670

I'm guessing there's three or four ways of fixing this:
1. Add the necessary profile relative envs to the display-manager.service environment
2. Add it to the greeter wrappers
2. Use pam or systemd to add a basic environment (not sure if  `/etc/environment` is sourced when running the display-manager, ie. if it's considered a user session, so might need to use pam)

1\. might be the best bet?
