From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 02:43:35 +0000
Message-ID: <68383.c529744772@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529744772
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

> I'm guessing there's three or four ways of fixing this:
> 
>     1. Add the necessary profile relative envs to the display-manager.service environment
> 
>     2. Add it to the greeter wrappers
> 
>     3. Use pam or systemd to add a basic environment (not sure if  `/etc/environment` is sourced when running the display-manager, ie. if it's considered a user session, so might need to use pam)
> 
> 
> 1. might be the best bet?

I'm thinking 1 would fix it for LightDM, but could this also be an issue we'll have with gnome 3.34's systemd units? And I'm pretty sure in general then, so I guess something like 3 would be best.
