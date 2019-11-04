From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink: broken on xorg.server > 1.19.6
Date: Mon, 04 Nov 2019 07:38:25 +0000
Message-ID: <62871.c549247616@nixpkgs.nixlore.dev>
In-Reply-To: <62871@nixpkgs.nixlore.dev>
References: <62871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62871#issuecomment-549247616
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did (with the PR which has now been merged):

1. 
```
 services.xserver.videoDrivers = [ "displaylink" ];
```
2. ```nixos-rebuild boot``` and reboot
3. run ```xrandr --listproviders``` and verify that you are seeing 2 providers
4. run ```xrandr --output DVI-I-I-1 --right-of eDP-1``` (or whatever your displays are called)
 

But some documentation would be fantastic!
