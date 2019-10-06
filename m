From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Sun, 06 Oct 2019 05:31:27 +0000
Message-ID: <70276.c538713580@nixpkgs.nixlore.dev>
In-Reply-To: <70276@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#issuecomment-538713580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @worldofpeace 
> install an icon theme

And widget style with color scheme what's more important.

> I think it might be easier to extend the existing qt5 module to support those other settings, and then after this qt4

Why not hold both into `qt.nix`? There will be too few qt4 settings.

> I'm pretty sure the gtk side of things would be completely blocked by #54150

No, not competely. They work fine with ini files until you use Wayland, only in that case you need dconf handling.

> I'd prefer if we could keep the PR smaller and not have any defaults like that yet.
Things like this aren't managed declaratively yet, so it might make the feature more difficult to land.

I can do this through separate PR. Actually I think that what most need from this feature. Not to customize everything by own, but choose from default themes. Few people have pure Qt or pure Gtk stack, most have mixed stack of programs, in that case there is no unified look by default.
https://wiki.archlinux.org/index.php/Uniform_look_for_Qt_and_GTK_applications
