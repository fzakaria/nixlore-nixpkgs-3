From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Gnome 3.12
Date: Tue, 20 May 2014 10:12:18 +0000
Message-ID: <2694.c43608030@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694#issuecomment-43608030
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat my nixos configuration? yes I'm sure. Also with gnome 3.10 there isn't this problem. I fear it must be some package using gnome 3.10 instead of the gnome 3.12 scope, but still I don't see why pyspotify gets evaluated.
Also there's no spotify when running nixos-rebuild dry-run with unfree enabled and printing the closure tree.

However this may clear up something. With this setup it still raises the error:
- Gnome 3.12 scope has no python override
- Gnome 3.10 has python3 = pkgs.python33Packages; and python = pkgs.python33;
- Use pkgs.gnome3_12 as gnome3 package set in nixos configuration.

That is, I've removed python override from gnome-3/3.12/default.nix and still gives the error. **But** removing it also from gnome-3/3.10 fixes the error.

So basically: the problem is in setting python3Packages = pkgs.python33Packages in gnome-3/3.10, even using gnome 3.10 for the xserver configuration. Gnome 3.12 has nothing to do with that.

_Update_: the problem arises also by disabling gnome, the xserver and everything in my nixos configuration. I fear it must be something wrong with the usage of the newScope in gnome3 together with python3Packages = python33Packages; .
