From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Sat, 05 Oct 2019 02:53:06 +0000
Message-ID: <70357.c538610213@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-538610213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried testing plymouth in a VM, but it's pretty buggy in nixos so it never shows with or without the extra stuff in gdm. Shouldn't hurt to include though.

I think I might need to test this patch a little more if it fixes reloading on switch.
It seems that when dbus gets reloaded it isn't a problem now, but I'm not sure if it could still happen.

> I also added `mkdir -p /run/gdm/.config` in `pre-start` as gdm would fail if the directory wasn't there (happned with a few VMs).

Right that's actually very important :+1:
