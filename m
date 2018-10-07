From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver.displayManager.job.execCmd' is defined multiple times
Date: Sun, 07 Oct 2018 16:06:11 +0000
Message-ID: <47945.c427664724@nixpkgs.nixlore.dev>
In-Reply-To: <47945@nixpkgs.nixlore.dev>
References: <47945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427664724
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad it worked. You should be able to replace `...gnome3.enable = true` with [`networking.networkmanager.enable = true`](https://nixos.org/nixos/options.html#networkmanager.enable), that way you'll avoid pulling in a bunch of stuff you don't necessarily want. I'm guessing this happened when trying to upgrade to 18.09?  Else I can't quite understand how gnome3 would pull in gdm.

A display manager is simply used to log into a desktop manager/environment like xfce.
