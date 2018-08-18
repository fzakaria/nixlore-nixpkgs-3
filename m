From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Sat, 18 Aug 2018 14:38:12 +0000
Message-ID: <44926.c414062383@nixpkgs.nixlore.dev>
In-Reply-To: <44926@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926#issuecomment-414062383
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely not the way to implement this.

I think this can be done by simply removing `gtk.enable = false;` from `mini.nix`, and replacing the `mkDefault` at the bottom of `gtk.nix` with `mkOptionDefault`. Then any greeter will be able to override the gtk default, and only one can be enabled because the options `services.xserver.displayManager.lightdm.greeter.{package,name}` can only be assigned once.
