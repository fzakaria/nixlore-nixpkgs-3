From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 needs boltd for Thunderbolt 3 support
Date: Mon, 18 Feb 2019 13:31:22 +0000
Message-ID: <55938.c464732275@nixpkgs.nixlore.dev>
In-Reply-To: <55938@nixpkgs.nixlore.dev>
References: <55938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55938#issuecomment-464732275
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Figure out how to get the systemd unit file linked

We'll have to make module, something like this:

https://github.com/NixOS/nixpkgs/blob/107215c1d0cf485de1e15b58404e732e9e58148a/nixos/modules/services/desktops/gnome3/evolution-data-server.nix#L35

Will probably need `services.udev.packages = [ pkgs.bolt ];` too.
