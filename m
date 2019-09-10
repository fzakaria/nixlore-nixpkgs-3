From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 02:44:05 +0000
Message-ID: <68383.c529744877@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529744877
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the services aren't normally run through bash (it's eg. done explicitly in [emacs.service](https://github.com/NixOS/nixpkgs/blob/a10ba70aa22fef699d075f6704b850764b1e8208/nixos/modules/services/editors/emacs.nix#L90)). GDM also has a really bare bones environment which is why we for instance do this in gnome-session:
https://github.com/NixOS/nixpkgs/blob/a10ba70aa22fef699d075f6704b850764b1e8208/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch#L11

Not sure what's the general opinion of adding the basic NixOS paths etc. by default to systemd services.
