From: "sveeke" <sveeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp server missing KDE option
Date: Mon, 29 Apr 2019 20:59:25 +0000
Message-ID: <57717.c487741695@nixpkgs.nixlore.dev>
In-Reply-To: <57717@nixpkgs.nixlore.dev>
References: <57717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57717#issuecomment-487741695
X-GitHub-Login: sveeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run to the same problem. Maybe someone can help us out? It doesn't matter what I do, it always defaults to xterm, while I use KDE on the computer I want to take over with it.

I added the following:
```
services.xrdp.enable = true;
networking.firewall.allowedTCPPorts = [ 3389 ];
```
And tried lots of different ways of writing kde/startkde/plasma5 etc. in the following line:
`services.xrdp.defaultWindowManager = "${pkgs.plasma5}";`

In https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/xrdp.nix it says that you could also use ~/startwm.sh, so I added that (with execution permission) with different stuff in it, but also to no avail.

Can anyone figure out what I (and @Zhen-hao) are doing wrong?
