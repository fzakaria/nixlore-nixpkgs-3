From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GVim built against GTK 3 can't find icons
Date: Tue, 07 Aug 2018 20:50:28 +0000
Message-ID: <44580.c411197963@nixpkgs.nixlore.dev>
In-Reply-To: <44580@nixpkgs.nixlore.dev>
References: <44580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44580#issuecomment-411197963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however, for me, opening this file-chooser dialogue produces many of the following warnings:

Yes, adding `gnome3.dconf` to `services.dbus.packages` is another thing you need to do if you build your DE yourself.

> Should the NixOS manual suggest, as it currently does not, installing such an icon theme if one doesn't install a desktop environment?

I was contemplating a section on creating custom DEs. In addition to icons and dconf, it could suggest things like polkit, udisks or other things you will see in a [full DE](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix). Or maybe this could go to wiki – if I recall correctly, some of the errors from above are already listed there.

> Even with the `adwaita-icon-theme` installed, opening GVim's find/replace dialogue produces the following warning, which I suppose indicates some further GNOME package I'm missing:

Yup, that would be `librsvg` `gdk_pixbuf` loader. You could fix it like this:

https://github.com/NixOS/nixpkgs/blob/5e21b90616152f8fd7c95df75ad22d634e8733c6/nixos/modules/services/x11/desktop-managers/xfce.nix#L109

Though I would expect `wrapGAppsHook` to take care of that.
