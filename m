From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Sat, 03 Feb 2018 11:43:24 +0000
Message-ID: <33787.c362800145@nixpkgs.nixlore.dev>
In-Reply-To: <33787@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#issuecomment-362800145
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also another nitpick, I've listed the package under the all-packages attribute `digitalbitbox` but the name is `dbb-app-${version}`. I'm pretty sure I should be consistent. Now dbb-app is the repository name that I'm pulling this package from, but digitalbitbox is more meaningful at first glance. Shall I just rename all `dbb-app` names to `digitalbitbox`?

@emmanuelrosa thanks for the tip. I'll be working on the module next :wink: was looking at the nitrokey, which is relatively similar to what you explained. They added their module in `nixos/modules/hardware/nitrokey.nix` so I'll basically learn from that and provide a software-only package, but also a hardware module.

As for my other problem. I basically rebased all my work and then cherry-picked it on top of `nixos-version --revision` in order to apply the udev changes and list this package in my configuration. Just got into the digitalbitbox so it all works :smile:... at least on my machine 😨
